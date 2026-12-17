// NixOS snowflake logo, usable as a legend in place of text.
//
// Use the legend string "NIXOS_LOGO" (see keys.scad); the legend's `size` is the
// overall height of the logo in mm.
//
// Source geometry: the official NixOS logomark (black, flat) SVG, with its six
// lambda polygons copied verbatim below in SVG units (+y is down in SVG, so the
// logo is flipped when it is scaled into OpenSCAD space).
//
// PRINTABILITY: in the original artwork the lambdas are only ~27.7 units apart
// on a logo that is ~2304 units wide. At keycap size that is roughly 0.1 mm,
// which a 0.2 mm nozzle cannot resolve - the lambdas would fuse into a blob.
// So each lambda is shrunk (offset) just enough to open the gaps up to
// $nixos_min_gap. This costs some stroke width, which is reported with echo()
// and checked against $nixos_min_stroke.

// smallest gap to leave between lambdas, in mm (~2 perimeters of a 0.2 mm nozzle)
$nixos_min_gap = 0.4;
// warn if the thinnest stroke ends up thinner than this, in mm
$nixos_min_stroke = 0.4;

NIXOS_LOGO = "NIXOS_LOGO";

// logo extents in SVG units
_nixos_height = 1995.3225;   // total height (y from -997.66 to 997.66)
_nixos_gap    = 27.7128;     // closest distance between neighbouring lambdas (16*sqrt(3))
_nixos_stroke = 221.7025;    // thinnest part of a lambda (128*sqrt(3))

_nixos_polys = [
      [[-624, 249.415], [-496, 27.713], [64, 997.661], [-192, 997.661], [-320, 775.959], [-448, 997.661], [-576, 997.661], [-640, 886.81], [-448, 554.256]],
      [[-528, -415.692], [-272, -415.692], [-832, 554.256], [-960, 332.554], [-832, 110.851], [-1088, 110.851], [-1152, 0], [-1088, -110.851], [-704, -110.851]],
      [[96, -665.108], [224, -443.405], [-896, -443.405], [-768, -665.108], [-512, -665.108], [-640, -886.81], [-576, -997.661], [-448, -997.661], [-256, -665.108]],
      [[624, -249.415], [496, -27.713], [-64, -997.661], [192, -997.661], [320, -775.959], [448, -997.661], [576, -997.661], [640, -886.81], [448, -554.256]],
      [[528, 415.692], [272, 415.692], [832, -554.256], [960, -332.554], [832, -110.851], [1088, -110.851], [1152, 0], [1088, 110.851], [704, 110.851]],
      [[-96, 665.108], [-224, 443.405], [896, 443.405], [768, 665.108], [512, 665.108], [640, 886.81], [576, 997.661], [448, 997.661], [256, 665.108]]
];

module nixos_logo_2d(height) {
  s = height / _nixos_height;
  // shrink every lambda by d on each side so that the gap grows by 2*d
  d = max(0, ($nixos_min_gap - _nixos_gap * s) / 2);
  stroke = _nixos_stroke * s - 2 * d;
  echo(str("NixOS logo: height=", height, "mm gap=", _nixos_gap * s + 2 * d, "mm stroke=", stroke, "mm"));
  if (stroke < $nixos_min_stroke)
    echo(str("WARNING: NixOS logo strokes are only ", stroke, "mm wide; make the logo larger or lower $nixos_min_gap"));
  scale([s, -s]) for (p = _nixos_polys) offset(delta = -d / s) polygon(p);
}
