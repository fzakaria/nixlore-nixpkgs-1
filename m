From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kitty
Date: Mon, 10 Mar 2025 16:42:02 +0000
Message-ID: <388742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388742
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

build `kitty` on default branch

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7cidapnfz12ygj9jdn7lah2j4rgn2khf-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/update-on-ox"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/f5aqar9b3852nwyyk9m6cgsmfzzxqj4s-fix-test_ssh_env_vars.patch
patching file kitty_tests/ssh.py
Hunk #1 succeeded at 255 with fuzz 2 (offset -17 lines).
applying patch /nix/store/xkh4vkpbd53i7vrmjslmznxghsi8qkfx-zsh-compinit.patch
patching file kitty_tests/ssh.py
Hunk #1 succeeded at 258 with fuzz 2 (offset -10 lines).
applying patch /nix/store/pq4w6nf0p1wrcwqmy1v4c1xybz2m11w4-disable-test_ssh_bootstrap_with_different_launchers.patch
patching file kitty_tests/ssh.py
Hunk #1 succeeded at 150 (offset -16 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

[K[1/30] Generating [32mwayland-xdg-shell-client-protocol.h[39m ...
[K[2/30] Generating [32mwayland-xdg-shell-client-protocol.c[39m ...
[K[3/30] Generating [32mwayland-viewporter-client-protocol.h[39m ...
[K[4/30] Generating [32mwayland-viewporter-client-protocol.c[39m ...
[K[5/30] Generating [32mwayland-relative-pointer-unstable-v1-client-protocol.h[39m ...
[K[6/30] Generating [32mwayland-relative-pointer-unstable-v1-client-protocol.c[39m ...
[K[7/30] Generating [32mwayland-pointer-constraints-unstable-v1-client-protocol.h[39m ...
[K[8/30] Generating [32mwayland-pointer-constraints-unstable-v1-client-protocol.c[39m ...
[K[9/30] Generating [32mwayland-xdg-decoration-unstable-v1-client-protocol.h[39m ...
[K[10/30] Generating [32mwayland-xdg-decoration-unstable-v1-client-protocol.c[39m ...
[K[11/30] Generating [32mwayland-primary-selection-unstable-v1-client-protocol.h[39m ...
[K[12/30] Generating [32mwayland-primary-selection-unstable-v1-client-protocol.c[39m ...
[K[13/30] Generating [32mwayland-text-input-unstable-v3-client-protocol.h[39m ...
[K[14/30] Generating [32mwayland-text-input-unstable-v3-client-protocol.c[39m ...
[K[15/30] Generating [32mwayland-xdg-activation-v1-client-protocol.h[39m ...
[K[16/30] Generating [32mwayland-xdg-activation-v1-client-protocol.c[39m ...
[K[17/30] Generating [32mwayland-tablet-unstable-v2-client-protocol.h[39m ...
[K[18/30] Generating [32mwayland-tablet-unstable-v2-client-protocol.c[39m ...
[K[19/30] Generating [32mwayland-cursor-shape-v1-client-protocol.h[39m ...
[K[20/30] Generating [32mwayland-cursor-shape-v1-client-protocol.c[39m ...
[K[21/30] Generating [32mwayland-fractional-scale-v1-client-protocol.h[39m ...
[K[22/30] Generating [32mwayland-fractional-scale-v1-client-protocol.c[39m ...
[K[23/30] Generating [32mwayland-single-pixel-buffer-v1-client-protocol.h[39m ...
[K[24/30] Generating [32mwayland-single-pixel-buffer-v1-client-protocol.c[39m ...
[K[25/30] Generating [32mwayland-idle-inhibit-unstable-v1-client-protocol.h[39m ...
[K[26/30] Generating [32mwayland-idle-inhibit-unstable-v1-client-protocol.c[39m ...
[K[27/30] Generating [32mwayland-kwin-blur-v1-client-protocol.h[39m ...
[K[28/30] Generating [32mwayland-kwin-blur-v1-client-protocol.c[39m ...
[K[29/30] Generating [32mwayland-wlr-layer-shell-unstable-v1-client-protocol.h[39m ...
[K[30/30] Generating [32mwayland-wlr-layer-shell-unstable-v1-client-protocol.c[39m ... done

[K[1/127] Compiling [32mkitty/screen.c[39m ...
[K[2/127] Compiling [32m[wayland] glfw/wl_window.c[39m ...
[K[3/127] Compiling [32m[x11] glfw/x11_window.c[39m ...
[K[4/127] Compiling [32mkitty/glfw.c[39m ...
[K[5/127] Compiling [32mkitty/graphics.c[39m ...
[K[6/127] Compiling [32mkitty/fonts.c[39m ...
[K[7/127] Compiling [32mkitty/child-monitor.c[39m ...
[K[8/127] Compiling [32mkitty/shaders.c[39m ...
[K[9/127] Compiling [32mkitty/state.c[39m ...
[K[10/127] Compiling [32mkitty/unicode-data.c[39m ...
[K[11/127] Compiling [32mkitty/vt-parser.c[39m ...
[K[12/127] Compiling [32mkitty/vt-parser.c[39m ...
[K[13/127] Compiling [32mkitty/freetype.c[39m ...
[K[14/127] Compiling [32m[x11] glfw/input.c[39m ...
[K[15/127] Compiling [32m[wayland] glfw/input.c[39m ...
[K[16/127] Compiling [32mkitty/mouse.c[39m ...
[K[17/127] Compiling [32m[x11] glfw/xkb_glfw.c[39m ...
[K[18/127] Compiling [32m[wayland] glfw/xkb_glfw.c[39m ...
[K[19/127] Compiling [32m[wayland] glfw/wl_client_side_decorations.c[39m ...
[K[20/127] Compiling [32mkitty/line.c[39m ...
[K[21/127] Compiling [32m[x11] glfw/window.c[39m ...
[K[22/127] Compiling [32m[wayland] glfw/window.c[39m ...
[K[23/127] Compiling [32m[wayland] glfw/wl_init.c[39m ...
[K[24/127] Compiling [32mkittens/transfer/algorithm.c[39m ...
[K[25/127] Compiling [32mkitty/glfw-wrapper.c[39m ...
[K[26/127] Compiling [32mkitty/colors.c[39m ...
[K[27/127] Compiling [32mkitty/disk-cache.c[39m ...
[K[28/127] Compiling [32mkitty/data-types.c[39m ...
[K[29/127] Compiling [32m[x11] glfw/x11_init.c[39m ...
[K[30/127] Compiling [32mkitty/freetype_render_ui_text.c[39m ...
[K[31/127] Compiling [32mkitty/line-buf.c[39m ...
[K[32/127] Compiling [32m[x11] glfw/egl_context.c[39m ...
[K[33/127] Compiling [32m[wayland] glfw/egl_context.c[39m ...
[K[34/127] Compiling [32mkitty/fontconfig.c[39m ...
[K[35/127] Compiling [32mkitty/keys.c[39m ...
[K[36/127] Compiling [32m[x11] glfw/glx_context.c[39m ...
[K[37/127] Compiling [32mkitty/history.c[39m ...
[K[38/127] Compiling [32m[x11] glfw/x11_monitor.c[39m ...
[K[39/127] Compiling [32mkitty/crypto.c[39m ...
[K[40/127] Compiling [32m[x11] glfw/context.c[39m ...
[K[41/127] Compiling [32m[wayland] glfw/context.c[39m ...
[K[42/127] Compiling [32m[x11] glfw/ibus_glfw.c[39m ...
[K[43/127] Compiling [32m[wayland] glfw/ibus_glfw.c[39m ...
[K[44/127] Compiling [32mkitty/font-names.c[39m ...
[K[45/127] Compiling [32mkitty/key_encoding.c[39m ...
[K[46/127] Compiling [32mkitty/launcher/main.c[39m ...
[K[47/127] Compiling [32m[x11] glfw/monitor.c[39m ...
[K[48/127] Compiling [32m[wayland] glfw/monitor.c[39m ...
[K[49/127] Compiling [32m[x11] glfw/backend_utils.c[39m ...
[K[50/127] Compiling [32m[wayland] glfw/backend_utils.c[39m ...
[K[51/127] Compiling [32m[x11] glfw/dbus_glfw.c[39m ...
[K[52/127] Compiling [32m[wayland] glfw/dbus_glfw.c[39m ...
[K[53/127] Compiling [32mkitty/charsets.c[39m ...
[K[54/127] Compiling [32m[x11] glfw/linux_joystick.c[39m ...
[K[55/127] Compiling [32m[wayland] glfw/linux_joystick.c[39m ...
[K[56/127] Compiling [32m[x11] glfw/init.c[39m ...
[K[57/127] Compiling [32m[wayland] glfw/init.c[39m ...
[K[58/127] Compiling [32mkitty/launcher/single-instance.c[39m ...
[K[59/127] Compiling [32mkitty/gl.c[39m ...
[K[60/127] Compiling [32m[x11] glfw/vulkan.c[39m ...
[K[61/127] Compiling [32m[wayland] glfw/vulkan.c[39m ...
[K[62/127] Compiling [32m[x11] glfw/osmesa_context.c[39m ...
[K[63/127] Compiling [32m[wayland] glfw/osmesa_context.c[39m ...
[K[64/127] Compiling [32mkitty/cursor.c[39m ...
[K[65/127] Compiling [32mkitty/desktop.c[39m ...
[K[66/127] Compiling [32mkitty/animation.c[39m ...
[K[67/127] Compiling [32mkitty/loop-utils.c[39m ...
[K[68/127] Compiling [32m3rdparty/ringbuf/ringbuf.c[39m ...
[K[69/127] Compiling [32m[x11] glfw/linux_desktop_settings.c[39m ...
[K[70/127] Compiling [32m[wayland] glfw/linux_desktop_settings.c[39m ...
[K[71/127] Compiling [32mkitty/simd-string.c[39m ...
[K[72/127] Compiling [32m[x11] glfw/linux_notify.c[39m ...
[K[73/127] Compiling [32m[wayland] glfw/linux_notify.c[39m ...
[K[74/127] Compiling [32mkitty/systemd.c[39m ...
[K[75/127] Compiling [32mkitty/child.c[39m ...
[K[76/127] Compiling [32mkitty/shlex.c[39m ...
[K[77/127] Compiling [32m[wayland] glfw/wayland-tablet-unstable-v2-client-protocol.c[39m ...
[K[78/127] Compiling [32m[wayland] glfw/wl_monitor.c[39m ...
[K[79/127] Compiling [32m[wayland] glfw/wl_text_input.c[39m ...
[K[80/127] Compiling [32mkitty/kittens.c[39m ...
[K[81/127] Compiling [32m3rdparty/base64/lib/codec_choose.c[39m ...
[K[82/127] Compiling [32mkitty/hyperlink.c[39m ...
[K[83/127] Compiling [32mkitty/cursor_trail.c[39m ...
[K[84/127] Compiling [32mkitty/png-reader.c[39m ...
[K[85/127] Compiling [32m[wayland] glfw/wayland-xdg-shell-client-protocol.c[39m ...
[K[86/127] Compiling [32mkitty/rowcolumn-diacritics.c[39m ...
[K[87/127] Compiling [32m[wayland] glfw/wayland-primary-selection-unstable-v1-client-protocol.c[39m ...
[K[88/127] Compiling [32mkitty/wcswidth.c[39m ...
[K[89/127] Compiling [32mkitty/text-cache.c[39m ...
[K[90/127] Compiling [32m[wayland] glfw/wayland-pointer-constraints-unstable-v1-client-protocol.c[39m ...
[K[91/127] Compiling [32mkitty/glyph-cache.c[39m ...
[K[92/127] Compiling [32mkitty/window_logo.c[39m ...
[K[93/127] Compiling [32mkitty/fast-file-copy.c[39m ...
[K[94/127] Compiling [32m[wayland] glfw/wayland-text-input-unstable-v3-client-protocol.c[39m ...
[K[95/127] Compiling [32m[wayland] glfw/wayland-wlr-layer-shell-unstable-v1-client-protocol.c[39m ...
[K[96/127] Compiling [32m3rdparty/base64/lib/lib.c[39m ...
[K[97/127] Compiling [32m[x11] glfw/posix_thread.c[39m ...
[K[98/127] Compiling [32m[wayland] glfw/posix_thread.c[39m ...
[K[99/127] Compiling [32m[wayland] glfw/wayland-xdg-activation-v1-client-protocol.c[39m ...
[K[100/127] Compiling [32m[wayland] glfw/wayland-xdg-decoration-unstable-v1-client-protocol.c[39m ...
[K[101/127] Compiling [32m[wayland] glfw/wayland-relative-pointer-unstable-v1-client-protocol.c[39m ...
[K[102/127] Compiling [32m[wayland] glfw/wayland-cursor-shape-v1-client-protocol.c[39m ...
[K[103/127] Compiling [32m[wayland] glfw/wayland-fractional-scale-v1-client-protocol.c[39m ...
[K[104/127] Compiling [32m[wayland] glfw/wayland-idle-inhibit-unstable-v1-client-protocol.c[39m ...
[K[105/127] Compiling [32m[wayland] glfw/wayland-viewporter-client-protocol.c[39m ...
[K[106/127] Compiling [32mkitty/logging.c[39m ...
[K[107/127] Compiling [32m3rdparty/base64/lib/arch/neon64/codec.c[39m ...
[K[108/127] Compiling [32m[wayland] glfw/wayland-single-pixel-buffer-v1-client-protocol.c[39m ...
[K[109/127] Compiling [32m3rdparty/base64/lib/tables/tables.c[39m ...
[K[110/127] Compiling [32m[wayland] glfw/wl_cursors.c[39m ...
[K[111/127] Compiling [32m3rdparty/base64/lib/arch/neon32/codec.c[39m ...
[K[112/127] Compiling [32m[wayland] glfw/wayland-kwin-blur-v1-client-protocol.c[39m ...
[K[113/127] Compiling [32m3rdparty/base64/lib/arch/avx/codec.c[39m ...
[K[114/127] Compiling [32m3rdparty/base64/lib/arch/ssse3/codec.c[39m ...
[K[115/127] Compiling [32m3rdparty/base64/lib/arch/sse41/codec.c[39m ...
[K[116/127] Compiling [32m3rdparty/base64/lib/arch/sse42/codec.c[39m ...
[K[117/127] Compiling [32m3rdparty/base64/lib/arch/avx2/codec.c[39m ...
[K[118/127] Compiling [32mkitty/utmp.c[39m ...
[K[119/127] Compiling [32m3rdparty/base64/lib/arch/avx512/codec.c[39m ...
[K[120/127] Compiling [32m3rdparty/base64/lib/arch/generic/codec.c[39m ...
[K[121/127] Compiling [32mkitty/cleanup.c[39m ...
[K[122/127] Compiling [32m[x11] glfw/monotonic.c[39m ...
[K[123/127] Compiling [32m[wayland] glfw/monotonic.c[39m ...
[K[124/127] Compiling [32mkitty/monotonic.c[39m ...
[K[125/127] Compiling [32mkitty/simd-string-128.c[39m ...
[K[126/127] Compiling [32mkitty/simd-string-256.c[39m ...
[K[127/127] Compiling [32mkitty/gl-wrapper.c[39m ... done

[K[1/5] Linking [32mkitty/fast_data_types[39m ...
[K[2/5] Linking [32m[x11] kitty/glfw-x11[39m ...
[K[3/5] Linking [32m[wayland] kitty/glfw-wayland[39m ...
[K[4/5] Linking [32mkittens/transfer/rsync[39m ...
[K[5/5] Linking [32mlauncher[39m ... done
encoding
container/list
crypto/internal/alias
kitty
unicode/utf16
internal/nettrace
github.com/seancfoley/ipaddress-go/ipaddr/addrerr
github.com/seancfoley/ipaddress-go/ipaddr/addrstr
crypto/internal/boring/sig
github.com/shirou/gopsutil/v3/common
github.com/seancfoley/ipaddress-go/ipaddr/addrstrparam
crypto/subtle
golang.org/x/exp/constraints
vendor/golang.org/x/crypto/cryptobyte/asn1
vendor/golang.org/x/crypto/internal/alias
log/internal
image/color
golang.org/x/exp/slices
hash
crypto/internal/randutil
encoding/binary
bufio
encoding/base32
context
vendor/golang.org/x/net/dns/dnsmessage
crypto/cipher
internal/singleflight
github.com/bmatcuk/doublestar/v4
encoding/hex
github.com/ALTree/bigfloat
math/rand/v2
hash/crc32
crypto
internal/weak
github.com/seancfoley/bintree/tree
io/ioutil
net/url
crypto/md5
crypto/internal/edwards25519/field
crypto/internal/boring
os/user
compress/flate
compress/bzip2
os/exec
database/sql/driver
encoding/xml
crypto/rand
crypto/sha1
crypto/aes
crypto/des
internal/concurrent
archive/tar
crypto/internal/nistec/fiat
unique
embed
crypto/internal/bigmod
crypto/internal/boring/bbig
encoding/base64
crypto/sha512
encoding/asn1
crypto/hmac
crypto/internal/edwards25519
golang.org/x/sys/unix
net/netip
vendor/golang.org/x/crypto/chacha20
vendor/golang.org/x/crypto/internal/poly1305
vendor/golang.org/x/sys/cpu
github.com/shirou/gopsutil/v3/internal/common
vendor/golang.org/x/crypto/hkdf
encoding/json
mime
crypto/rc4
compress/gzip
crypto/rsa
crypto/sha256
crypto/dsa
encoding/pem
vendor/golang.org/x/crypto/chacha20poly1305
vendor/golang.org/x/crypto/sha3
crypto/ed25519
vendor/golang.org/x/text/transform
log
vendor/golang.org/x/net/http2/hpack
maps
mime/quotedprintable
vendor/golang.org/x/crypto/cryptobyte
crypto/internal/mlkem768
crypto/x509/pkix
vendor/golang.org/x/text/unicode/norm
net/http/internal
net/http/internal/ascii
vendor/golang.org/x/text/unicode/bidi
regexp/syntax
archive/zip
os/signal
image
hash/adler32
golang.org/x/image/tiff/lzw
compress/lzw
image/color/palette
compress/zlib
github.com/rwcarlsen/goexif/tiff
golang.org/x/image/riff
kitty/tools/utils/secrets
net
github.com/dlclark/regexp2/syntax
flag
howett.net/plist
vendor/golang.org/x/text/secure/bidirule
crypto/internal/nistec
github.com/rwcarlsen/goexif/exif
golang.org/x/image/bmp
image/internal/imageutil
image/png
golang.org/x/image/vp8l
golang.org/x/image/ccitt
golang.org/x/image/vp8
regexp
image/draw
image/jpeg
github.com/klauspost/cpuid/v2
vendor/golang.org/x/net/idna
golang.org/x/image/tiff
image/gif
golang.org/x/image/webp
crypto/ecdh
crypto/elliptic
github.com/kovidgoyal/imaging
github.com/disintegration/imaging
crypto/internal/hpke
github.com/dlclark/regexp2
crypto/ecdsa
github.com/zeebo/xxh3
github.com/shirou/gopsutil/v3/mem
github.com/tklauser/numcpus
github.com/edwvee/exiffix
github.com/tklauser/go-sysconf
github.com/shirou/gopsutil/v3/cpu
github.com/alecthomas/chroma/v2
vendor/golang.org/x/net/http/httpproxy
github.com/shirou/gopsutil/v3/net
github.com/google/uuid
net/textproto
crypto/x509
github.com/seancfoley/ipaddress-go/ipaddr
vendor/golang.org/x/net/http/httpguts
mime/multipart
github.com/shirou/gopsutil/v3/process
github.com/alecthomas/chroma/v2/styles
github.com/alecthomas/chroma/v2/lexers
crypto/tls
net/http/httptrace
net/http
kitty/tools/utils
kitty/tools/utils/shlex
kitty/tools/tty
kitty/tools/utils/base85
kitty/tools/utils/paths
kitty/tools/rsync
kitty/tools/wcswidth
kitty/tools/crypto
kitty/tools/tui/shell_integration
kitty/tools/utils/style
kitty/tools/utils/humanize
kitty/tools/cli/markup
kitty/tools/tui/sgr
kitty/tools/tui/loop
kitty/tools/cli
kitty/tools/cmd/mouse_demo
kitty/tools/config
kitty/tools/tui/shortcuts
kitty/kittens/hyperlinked_grep
kitty/kittens/notify
kitty/tools/utils/shm
kitty/kittens/query_terminal
kitty/kittens/show_key
kitty/tools/tui/readline
kitty/tools/tui
kitty/tools/cmd/atexit
kitty/tools/utils/images
kitty/tools/tui/subseq
kitty/kittens/clipboard
kitty/tools/unicode_names
kitty/tools/cmd/run_shell
kitty/tools/cmd/update_self
kitty/tools/cmd/show_error
kitty/tools/cmd/edit_in_kitty
kitty/kittens/ask
kitty/tools/tui/graphics
kitty/kittens/hints
kitty/tools/cmd/at
kitty/tools/themes
kitty/kittens/unicode_input
kitty/tools/cmd/benchmark
kitty/kittens/icat
kitty/kittens/choose_fonts
kitty/kittens/themes
kitty/kittens/ssh
kitty/kittens/transfer
kitty/kittens/diff
kitty/tools/cmd/pytest
kitty/tools/cmd/tool
kitty/tools/cmd/completion
kitty/tools/cmd
make docs
make -C docs man
make[1]: Entering directory '/build/source/docs'
sphinx-build -M man "." "_build" -n -q -j auto -T   
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: '/homeless-shelter'
Matplotlib created a temporary cache directory at /build/matplotlib-2g9ja_rz because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
[31m/build/source/docs/changelog.rst:3668: ERROR: git commit id "8dea5b3" not recognized. [docutils][39;49;00m
[31m/build/source/docs/changelog.rst:3783: ERROR: git commit id "ad1109b" not recognized. [docutils][39;49;00m
[31m/build/source/docs/changelog.rst:3795: ERROR: git commit id "889ca77" not recognized. [docutils][39;49;00m
make[1]: Leaving directory '/build/source/docs'
make -C docs html
make[1]: Entering directory '/build/source/docs'
sphinx-build -M html "." "_build" -n -q -j auto -T   
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: '/homeless-shelter'
Matplotlib created a temporary cache directory at /build/matplotlib-uk00he5i because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
/nix/store/l1wh8ffyg1lm5r9zsmz6cxs1v00mqm7p-python3.12-sphinxext-opengraph-0.9.1/lib/python3.12/site-packages/sphinxext/opengraph/socialcards.py:168: UserWarning: Glyph 10084 (\N{HEAVY BLACK HEART}) missing from font(s) Roboto Flex.
  fig.savefig(path, facecolor=None)
/nix/store/l1wh8ffyg1lm5r9zsmz6cxs1v00mqm7p-python3.12-sphinxext-opengraph-0.9.1/lib/python3.12/site-packages/sphinxext/opengraph/socialcards.py:168: UserWarning: Glyph 65039 (\N{VARIATION SELECTOR-16}) missing from font(s) Roboto Flex.
  fig.savefig(path, facecolor=None)
make[1]: Leaving directory '/build/source/docs'

[K[1/2] Compiling [32mkitty/launcher/main.c[39m ...
[K[2/2] Compiling [32mkitty/launcher/single-instance.c[39m ... done

[K[1/1] Linking [32mlauncher[39m ... done
kitty
kitty/tools/tui/shell_integration
kitty/tools/cli/markup
kitty/tools/tui/loop
kitty/tools/cli
kitty/tools/config
kitty/kittens/query_terminal
kitty/kittens/themes
kitty/tools/tui
kitty/kittens/ssh
kitty/kittens/hints
kitty/tools/cmd/run_shell
kitty/tools/cmd/update_self
kitty/kittens/transfer
kitty/kittens/icat
kitty/tools/cmd/at
kitty/kittens/diff
kitty/tools/cmd/completion
buildPhase completed in 1 minutes 19 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1
shrinking /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/lib/kitty/kittens/transfer/rsync.so
shrinking /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/lib/kitty/kitty/glfw-x11.so
shrinking /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/lib/kitty/kitty/glfw-wayland.so
shrinking /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/bin/kitten
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/bin/.kitty-wrapped
shrinking /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/bin/kitty
checking for references to /build/ in /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
gzipping man pages under /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/share/man/
patching script interpreter paths in /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1
stripping (with command strip and flags -S -p) in  /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/lib /nix/store/34m45khzwq8aj7dfancmp7n9qibccfdj-kitty-0.39.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2sf0qmp42jmghkp1xi4lnsyvxshsk6zg-kitty-0.39.1-terminfo
checking for references to /build/ in /nix/store/2sf0qmp42jmghkp1xi4lnsyvxshsk6zg-kitty-0.39.1-terminfo...
patching script interpreter paths in /nix/store/2sf0qmp42jmghkp1xi4lnsyvxshsk6zg-kitty-0.39.1-terminfo
shrinking RPATHs of ELF executables and libraries in /nix/store/nybpxzbhsdwpb4w26jhi3gzqmamax0n7-kitty-0.39.1-shell_integration
checking for references to /build/ in /nix/store/nybpxzbhsdwpb4w26jhi3gzqmamax0n7-kitty-0.39.1-shell_integration...
patching script interpreter paths in /nix/store/nybpxzbhsdwpb4w26jhi3gzqmamax0n7-kitty-0.39.1-shell_integration
shrinking RPATHs of ELF executables and libraries in /nix/store/jg38dlssy5920czg2ryn1kp34zqpzhmn-kitty-0.39.1-kitten
shrinking /nix/store/jg38dlssy5920czg2ryn1kp34zqpzhmn-kitty-0.39.1-kitten/bin/kitten
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/jg38dlssy5920czg2ryn1kp34zqpzhmn-kitty-0.39.1-kitten...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/jg38dlssy5920czg2ryn1kp34zqpzhmn-kitty-0.39.1-kitten
stripping (with command strip and flags -S -p) in  /nix/store/jg38dlssy5920czg2ryn1kp34zqpzhmn-kitty-0.39.1-kitten/bin
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
python3 setup.py  test
Running under CI: False

Fontconfig error: No writable cache directories
	/homeless-shelter/.cache/fontconfig
	/var/cache/fontconfig

Fontconfig error: No writable cache directories
	/homeless-shelter/.cache/fontconfig
	/var/cache/fontconfig

Fontconfig error: No writable cache directories
	/homeless-shelter/.cache/fontconfig
	/var/cache/fontconfig

Fontconfig error: No writable cache directories
	/homeless-shelter/.cache/fontconfig
	/var/cache/fontconfig
Go packages being tested: tools/tui/graphics tools/cmd/at tools/wcswidth tools/utils tools/tui/loop kittens/hints tools/utils/base85 tools/tui/sgr tools/utils/shm kittens/diff tools/utils/humanize tools/tui/subseq tools/tui/shell_integration tools/utils/shlex tools/config tools/simdstring tools/cli tools/unicode_names kittens/hyperlinked_grep tools/themes tools/tui/readline tools/rsync tools/tui kittens/transfer tools/utils/style kittens/ssh
test_backspace_wide_characters (kitty_tests.screen.TestScreen.test_backspace_wide_characters) ... ok
test_bottom_margin (kitty_tests.screen.TestScreen.test_bottom_margin) ... ok
test_char_manipulation (kitty_tests.screen.TestScreen.test_char_manipulation) ... ok
test_color_profile (kitty_tests.screen.TestScreen.test_color_profile) ... ok
test_color_stack (kitty_tests.screen.TestScreen.test_color_stack) ... ok
test_cursor_after_resize (kitty_tests.screen.TestScreen.test_cursor_after_resize) ... ok
test_cursor_hidden (kitty_tests.screen.TestScreen.test_cursor_hidden) ... ok
test_cursor_movement (kitty_tests.screen.TestScreen.test_cursor_movement) ... ok
test_detect_url (kitty_tests.screen.TestScreen.test_detect_url) ... ok
test_dirty_lines (kitty_tests.screen.TestScreen.test_dirty_lines) ... ok
test_draw_char (kitty_tests.screen.TestScreen.test_draw_char) ... ok
test_draw_fast (kitty_tests.screen.TestScreen.test_draw_fast) ... ok
test_emoji_skin_tone_modifiers (kitty_tests.screen.TestScreen.test_emoji_skin_tone_modifiers) ... ok
test_erase_in_screen (kitty_tests.screen.TestScreen.test_erase_in_screen) ... ok
test_hyperlinks (kitty_tests.screen.TestScreen.test_hyperlinks) ... ok
test_key_encoding_flags_stack (kitty_tests.screen.TestScreen.test_key_encoding_flags_stack) ... ok
test_margins (kitty_tests.screen.TestScreen.test_margins) ... ok
test_osc_52 (kitty_tests.screen.TestScreen.test_osc_52) ... ok
test_pagerhist (kitty_tests.screen.TestScreen.test_pagerhist) ... ok
test_pointer_shapes (kitty_tests.screen.TestScreen.test_pointer_shapes) ... ok
test_prompt_marking (kitty_tests.screen.TestScreen.test_prompt_marking) ... ok
test_regional_indicators (kitty_tests.screen.TestScreen.test_regional_indicators) ... ok
test_rep (kitty_tests.screen.TestScreen.test_rep) ... ok
test_resize (kitty_tests.screen.TestScreen.test_resize) ... ok
test_scrollback_fill_after_resize (kitty_tests.screen.TestScreen.test_scrollback_fill_after_resize) ... ok
test_selection_as_text (kitty_tests.screen.TestScreen.test_selection_as_text) ... ok
test_serialize (kitty_tests.screen.TestScreen.test_serialize) ... ok
test_sgr (kitty_tests.screen.TestScreen.test_sgr) ... ok
test_soft_hyphen (kitty_tests.screen.TestScreen.test_soft_hyphen) ... ok
test_tab_stops (kitty_tests.screen.TestScreen.test_tab_stops) ... ok
test_top_and_bottom_margin (kitty_tests.screen.TestScreen.test_top_and_bottom_margin) ... ok
test_top_margin (kitty_tests.screen.TestScreen.test_top_margin) ... ok
test_user_marking (kitty_tests.screen.TestScreen.test_user_marking) ... ok
test_variation_selectors (kitty_tests.screen.TestScreen.test_variation_selectors) ... ok
test_wrapping_serialization (kitty_tests.screen.TestScreen.test_wrapping_serialization) ... ok
test_writing_with_cursor_on_trailer_of_wide_character (kitty_tests.screen.TestScreen.test_writing_with_cursor_on_trailer_of_wide_character) ... ok
test_zwj (kitty_tests.screen.TestScreen.test_zwj) ... ok
test_base64_streaming_decoder (kitty_tests.clipboard.TestClipboard.test_base64_streaming_decoder) ... ok
test_clipboard_write_request (kitty_tests.clipboard.TestClipboard.test_clipboard_write_request) ... ok
test_bash_integration (kitty_tests.shell_integration.ShellIntegration.test_bash_integration) ... ok
test_fish_integration (kitty_tests.shell_integration.ShellIntegration.test_fish_integration) ... ok
test_zsh_integration (kitty_tests.shell_integration.ShellIntegration.test_zsh_integration) ... ok
test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_bash_integration) ... ok
test_fish_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_fish_integration) ... ok
test_zsh_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_zsh_integration) ... ok
test_basic_pty_operations (kitty_tests.ssh.SSHKitten.test_basic_pty_operations) ... ok
test_ssh_bootstrap_with_different_launchers (kitty_tests.ssh.SSHKitten.test_ssh_bootstrap_with_different_launchers) ... ok
test_ssh_connection_data (kitty_tests.ssh.SSHKitten.test_ssh_connection_data) ... ok
test_ssh_copy (kitty_tests.ssh.SSHKitten.test_ssh_copy) ... ok
test_ssh_env_vars (kitty_tests.ssh.SSHKitten.test_ssh_env_vars) ... ok
test_ssh_leading_data (kitty_tests.ssh.SSHKitten.test_ssh_leading_data) ... ok
test_ssh_login_shell_detection (kitty_tests.ssh.SSHKitten.test_ssh_login_shell_detection) ... ok
test_ssh_shell_integration (kitty_tests.ssh.SSHKitten.test_ssh_shell_integration) ... ok
test_parsing_of_open_actions (kitty_tests.open_actions.TestOpenActions.test_parsing_of_open_actions) ... ok
test_box_drawing (kitty_tests.fonts.Rendering.test_box_drawing) ... ok
test_coalesce_symbol_maps (kitty_tests.fonts.Rendering.test_coalesce_symbol_maps) ... ok
test_emoji_presentation (kitty_tests.fonts.Rendering.test_emoji_presentation) ... ok
test_fallback_font_not_last_resort (kitty_tests.fonts.Rendering.test_fallback_font_not_last_resort) ... skipped 'Only macOS has a Last Resort font'
test_font_rendering (kitty_tests.fonts.Rendering.test_font_rendering) ... ok
test_shaping (kitty_tests.fonts.Rendering.test_shaping) ... ok
test_sprite_map (kitty_tests.fonts.Rendering.test_sprite_map) ... ok
test_font_selection (kitty_tests.fonts.Selection.test_font_selection) ... ok
test_shm_with_kitten (kitty_tests.shm.SHMTest.test_shm_with_kitten) ... ok
test_elliptic_curve_data_exchange (kitty_tests.crypto.TestCrypto.test_elliptic_curve_data_exchange) ... ok
test_desktop_notify (kitty_tests.notifications.TestNotifications.test_desktop_notify) ... [15.591] Ignoring invalid base64 encoded data in notification request
[15.591] Ignoring invalid base64 encoded data in notification request
[15.592] Ignoring invalid base64 encoded data in notification request
[15.592] Ignoring invalid base64 encoded data in notification request
[15.593] Received incomplete encoded data for notification request
[15.593] Received incomplete encoded data for notification request
[15.593] Received incomplete encoded data for notification request
[15.593] Received incomplete encoded data for notification request
[15.593] Received incomplete encoded data for notification request
[15.593] Received incomplete encoded data for notification request
[15.594] Received incomplete encoded data for notification request
[15.594] Received incomplete encoded data for notification request
ok
test_encode_key_event (kitty_tests.keys.TestKeys.test_encode_key_event) ... ok
test_encode_mouse_event (kitty_tests.keys.TestKeys.test_encode_mouse_event) ... ok
test_mapping (kitty_tests.keys.TestKeys.test_mapping) ... ok
test_conf_parsing (kitty_tests.options.TestConfParsing.test_conf_parsing) ... ok
test_file_get (kitty_tests.file_transmission.TestFileTransmission.test_file_get) ... ok
test_parse_ftc (kitty_tests.file_transmission.TestFileTransmission.test_parse_ftc) ... ok
test_rsync_hashers (kitty_tests.file_transmission.TestFileTransmission.test_rsync_hashers) ... ok
test_rsync_roundtrip (kitty_tests.file_transmission.TestFileTransmission.test_rsync_roundtrip) ... ok
test_transfer_receive (kitty_tests.file_transmission.TestFileTransmission.test_transfer_receive) ... ok
test_transfer_send (kitty_tests.file_transmission.TestFileTransmission.test_transfer_send) ... ok
test_mouse_selection (kitty_tests.mouse.TestMouse.test_mouse_selection) ... ok
test_atexit (kitty_tests.atexit.Atexit.test_atexit) ... ok
test_completion (kitty_tests.completion.TestCompletion.test_completion) ... ok
test_all_kitten_names (kitty_tests.check_build.TestBuild.test_all_kitten_names) ... ok
test_ca_certificates (kitty_tests.check_build.TestBuild.test_ca_certificates) ... skipped 'CA certificates are only tested on frozen builds'
test_docs_url (kitty_tests.check_build.TestBuild.test_docs_url) ... ok
test_exe (kitty_tests.check_build.TestBuild.test_exe) ... ok
test_filesystem_locations (kitty_tests.check_build.TestBuild.test_filesystem_locations) ... ok
test_glfw_modules (kitty_tests.check_build.TestBuild.test_glfw_modules) ... ok
test_launcher_ensures_stdio (kitty_tests.check_build.TestBuild.test_launcher_ensures_stdio) ... ok
test_loading_extensions (kitty_tests.check_build.TestBuild.test_loading_extensions) ... ok
test_loading_shaders (kitty_tests.check_build.TestBuild.test_loading_shaders) ... ok
test_os_window_size_calculation (kitty_tests.glfw.TestGLFW.test_os_window_size_calculation) ... ok
test_utf_8_strndup (kitty_tests.glfw.TestGLFW.test_utf_8_strndup) ... ok
test_animation_frame_loading (kitty_tests.graphics.TestGraphics.test_animation_frame_loading) ... ok
test_cached_rgba_conversion (kitty_tests.graphics.TestGraphics.test_cached_rgba_conversion) ... ok
test_disk_cache (kitty_tests.graphics.TestGraphics.test_disk_cache) ... ok
test_gr_delete (kitty_tests.graphics.TestGraphics.test_gr_delete) ... ok
test_gr_operations_with_numbers (kitty_tests.graphics.TestGraphics.test_gr_operations_with_numbers) ... ok
test_gr_reset (kitty_tests.graphics.TestGraphics.test_gr_reset) ... ok
test_gr_scroll (kitty_tests.graphics.TestGraphics.test_gr_scroll) ... ok
test_graphics_quota_enforcement (kitty_tests.graphics.TestGraphics.test_graphics_quota_enforcement) ... ok
test_image_layer_grouping (kitty_tests.graphics.TestGraphics.test_image_layer_grouping) ... ok
test_image_parents (kitty_tests.graphics.TestGraphics.test_image_parents) ... ok
test_image_put (kitty_tests.graphics.TestGraphics.test_image_put) ... ok
test_load_images (kitty_tests.graphics.TestGraphics.test_load_images) ... ok
test_load_png (kitty_tests.graphics.TestGraphics.test_load_png) ... ok
test_load_png_simple (kitty_tests.graphics.TestGraphics.test_load_png_simple) ... ok
test_suppressing_gr_command_responses (kitty_tests.graphics.TestGraphics.test_suppressing_gr_command_responses) ... ok
test_unicode_placeholders (kitty_tests.graphics.TestGraphics.test_unicode_placeholders) ... ok
test_unicode_placeholders_3rd_combining_char (kitty_tests.graphics.TestGraphics.test_unicode_placeholders_3rd_combining_char) ... ok
test_unicode_placeholders_multiple_placements (kitty_tests.graphics.TestGraphics.test_unicode_placeholders_multiple_placements) ... ok
test_unicode_placeholders_scroll (kitty_tests.graphics.TestGraphics.test_unicode_placeholders_scroll) ... ok
test_xor_data (kitty_tests.graphics.TestGraphics.test_xor_data) ... ok
test_layout_operations (kitty_tests.layout.TestLayout.test_layout_operations) ... ok
test_overlay_layout_operations (kitty_tests.layout.TestLayout.test_overlay_layout_operations) ... ok
test_splits (kitty_tests.layout.TestLayout.test_splits) ... ok
test_search_query_parser (kitty_tests.search_query_parser.TestSQP.test_search_query_parser) ... ok
test_ansi_repr (kitty_tests.datatypes.TestDataTypes.test_ansi_repr) ... ok
test_bracketed_paste_sanitizer (kitty_tests.datatypes.TestDataTypes.test_bracketed_paste_sanitizer) ... ok
test_expand_ansi_c_escapes (kitty_tests.datatypes.TestDataTypes.test_expand_ansi_c_escapes) ... ok
test_historybuf (kitty_tests.datatypes.TestDataTypes.test_historybuf) ... ok
test_line (kitty_tests.datatypes.TestDataTypes.test_line) ... ok
test_linebuf (kitty_tests.datatypes.TestDataTypes.test_linebuf) ... ok
test_notify_identifier_sanitization (kitty_tests.datatypes.TestDataTypes.test_notify_identifier_sanitization) ... ok
test_replace_c0_codes (kitty_tests.datatypes.TestDataTypes.test_replace_c0_codes) ... ok
test_rewrap_narrower (kitty_tests.datatypes.TestDataTypes.test_rewrap_narrower) ... ok
test_rewrap_simple (kitty_tests.datatypes.TestDataTypes.test_rewrap_simple) ... ok
test_rewrap_wider (kitty_tests.datatypes.TestDataTypes.test_rewrap_wider) ... ok
test_shlex_split (kitty_tests.datatypes.TestDataTypes.test_shlex_split) ... ok
test_single_key (kitty_tests.datatypes.TestDataTypes.test_single_key) ... ok
test_strip_csi (kitty_tests.datatypes.TestDataTypes.test_strip_csi) ... ok
test_to_color (kitty_tests.datatypes.TestDataTypes.test_to_color) ... ok
test_url_at (kitty_tests.datatypes.TestDataTypes.test_url_at) ... ok
test_utils (kitty_tests.datatypes.TestDataTypes.test_utils) ... ok
test_base64 (kitty_tests.parser.TestParser.test_base64) ... ok
test_charsets (kitty_tests.parser.TestParser.test_charsets) ... ok
test_csi_code_rep (kitty_tests.parser.TestParser.test_csi_code_rep) ... ok
test_csi_codes (kitty_tests.parser.TestParser.test_csi_codes) ... ok
test_dcs_codes (kitty_tests.parser.TestParser.test_dcs_codes) ... ok
test_deccara (kitty_tests.parser.TestParser.test_deccara) ... ok
test_esc_codes (kitty_tests.parser.TestParser.test_esc_codes) ... ok
test_find_either_of_two_bytes (kitty_tests.parser.TestParser.test_find_either_of_two_bytes) ... ok
test_graphics_command (kitty_tests.parser.TestParser.test_graphics_command) ... ok
test_osc_codes (kitty_tests.parser.TestParser.test_osc_codes) ... ok
test_oth_codes (kitty_tests.parser.TestParser.test_oth_codes) ... ok
test_parser_threading (kitty_tests.parser.TestParser.test_parser_threading) ... ok
test_simple_parsing (kitty_tests.parser.TestParser.test_simple_parsing) ... ok
test_utf8_parsing (kitty_tests.parser.TestParser.test_utf8_parsing) ... ok
test_utf8_simd_decode (kitty_tests.parser.TestParser.test_utf8_simd_decode) ... ok
test_line_edit (kitty_tests.tui.TestTUI.test_line_edit) ... ok
test_multiprocessing_spawn (kitty_tests.tui.TestTUI.test_multiprocessing_spawn) ... ok
test_num_users (kitty_tests.utmp.UTMPTest.test_num_users) ... ok

----------------------------------------------------------------------
Ran 148 tests in 17.357s

OK (skipped=2)
All Go tests succeeded, ran in 18.0 seconds
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
```

### Additional context

Could be related to the Fish 4.0 update

### System metadata

```console
nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250310.2002676`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/cfp61mx2srymnxqdzl8f7fqzr5jir9kx-source`
```

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.) @tex @rvolosatovs @Luflosi @kashw2 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388742
