From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bambu-Studio crashes on launch
Date: Mon, 05 Feb 2024 12:57:50 +0000
Message-ID: <286485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286485
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I go to boot up bambu-studio, the splash screen briefly shows (albeit in all black) and after that the window opens (still all black) and then crashes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start bambu-studio (cli or desktop doesn't matter)

### Expected behavior
bambu-studio starts up as expected

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Terminal output:
```
❯ bambu-studio
[2024-02-05 13:50:05.233274] [0x00007fa09c941100] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
loading network module at /home/florian/.config/BambuStudio/plugins/libbambu_networking.so
after dlopen, network_module is 0x4420c00

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.412: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.413: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.413: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.414: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.416: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.417: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.477: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.482: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.483: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.483: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.545: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.545: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.545: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.545: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.550: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.550: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.550: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.550: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.554: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.554: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.554: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.554: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.557: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.557: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.557: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.557: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.560: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.560: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.560: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.560: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.564: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.564: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.564: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.564: gtk_widget_set_size_request: assertion 'width >= -1' failed

** (bambu-studio:14422): CRITICAL **: 13:50:05.700: Cannot register URI scheme wxfs more than once

** (bambu-studio:14422): CRITICAL **: 13:50:05.700: Cannot register URI scheme memory more than once

** (bambu-studio:14422): CRITICAL **: 13:50:05.705: Cannot register URI scheme wxfs more than once

** (bambu-studio:14422): CRITICAL **: 13:50:05.705: Cannot register URI scheme memory more than once

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.753: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.753: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.753: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.754: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.754: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.754: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.754: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.754: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.754: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.755: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.755: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.755: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.758: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.758: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.758: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.843: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.843: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.843: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.843: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.844: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.844: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.844: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.844: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.844: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.845: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.845: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.845: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.847: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.847: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.847: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.938: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.939: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.939: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.940: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.940: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.941: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.941: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.941: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.941: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:05.960: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.017: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.017: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.017: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.017: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.017: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.017: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.019: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.019: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.020: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.021: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.022: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.036: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.040: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.040: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.040: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.041: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.041: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.041: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.041: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.041: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.044: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.048: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.048: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.048: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.051: gtk_window_resize: assertion 'height > 0' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.051: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.051: gtk_widget_set_size_request: assertion 'width >= -1' failed
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
failed to bind extensions
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek

** (WebKitWebProcess:14502): WARNING **: 13:50:06.190: Can't connect to a11y bus: Could not connect: Permis
** (WebKitWebProcess:14503): WARNING **: 13:50:06.190: Can't connect to a11y bus: Could not connect: Permission denied
sion denied

** (WebKitWebProcess:14470): WARNING **: 13:50:06.205: Can't connect to a11y bus: Could not connect: Permission denied

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed

(bambu-studio:14422): Gtk-CRITICAL **: 13:50:06.248: gtk_widget_set_size_request: assertion 'width >= -1' failed
fish: Job 1, 'bambu-studio' terminated by signal SIGSEGV (Address boundary error)
```

### Notify maintainers
@zhaofengli 

### Metadata
On a Framework 13" AMD, 7840U with 64GB of RAM if that helps with anything :smile:
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231129.057f9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(florian): `"nixos-23.11, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/florian/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286485
