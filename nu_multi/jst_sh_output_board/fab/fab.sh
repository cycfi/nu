kikit panelize \
    --layout 'grid; rows: 4; cols: 2; space: 3mm' \
    --tabs 'fixed; width: 6mm; vcount: 1' \
    --cuts 'mousebites; drill: 0.5mm; spacing: 1mm; offset: -0.3mm; prolong: -0.3mm' \
    --post 'millradius: 1mm' \
    --framing 'railstb; width: 5mm; space: 3mm;' \
    --tooling '3hole; hoffset: 2.5mm; voffset: 2.5mm; size: 1.5mm' \
    --fiducials '3fid; hoffset: 5mm; voffset: 2.5mm; coppersize: 2mm; opening: 1mm;' \
    --text 'simple; text: JLCJLCJLCJLC; anchor: mt; voffset: 2.5mm; hjustify: center; vjustify: center;' \
    --post 'millradius: 1mm' \
    ../jst_sh_output_board.kicad_pcb jst_sh_output_board_panel.kicad_pcb

kikit fab jlcpcb --no-drc jst_sh_output_board_panel.kicad_pcb .
mv gerbers.zip jst_sh_output_board_gerbers.zip
