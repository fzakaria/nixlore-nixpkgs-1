From: "yodahuang" <yodahuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kitty
Date: Sun, 03 Nov 2024 20:34:34 +0000
Message-ID: <353489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353489
X-GitHub-Login: yodahuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build kitty from nixpkgs-unstable on aarch64-darwin

### Build log
```log
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1khsx4s6z6zv5528l9nqp1pykn2q3b6l-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/update-on-ox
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

[K[1/82] Compiling [32mkitty/screen.c[39m ...
[K[2/82] Compiling [32mkitty/unicode-data.c[39m ...
[K[3/82] Compiling [32m[cocoa] glfw/cocoa_window.m[39m ...
[K[4/82] Compiling [32mkitty/graphics.c[39m ...
[K[5/82] Compiling [32mkitty/glfw.c[39m ...
[K[6/82] Compiling [32mkitty/fonts.c[39m ...
[K[7/82] Compiling [32mkitty/child-monitor.c[39m ...
[K[8/82] Compiling [32mkitty/shaders.c[39m ...
[K[9/82] Compiling [32mkitty/core_text.m[39m ...
[K[10/82] Compiling [32mkitty/state.c[39m ...
[K[11/82] Compiling [32mkitty/vt-parser.c[39m ...
[K[12/82] Compiling [32mkitty/vt-parser.c[39m ...
[K[13/82] Compiling [32mkitty/cocoa_window.m[39m ...
[K[14/82] Compiling [32m[cocoa] glfw/input.c[39m ...
[K[15/82] Compiling [32m[cocoa] glfw/cocoa_init.m[39m ...
[K[16/82] Compiling [32mkitty/mouse.c[39m ...
[K[17/82] Compiling [32m[cocoa] glfw/window.c[39m ...
[K[18/82] Compiling [32mkitty/line.c[39m ...
[K[19/82] Compiling [32mkittens/transfer/algorithm.c[39m ...
[K[20/82] Compiling [32mkitty/glfw-wrapper.c[39m ...
[K[21/82] Compiling [32mkitty/disk-cache.c[39m ...
[K[22/82] Compiling [32mkitty/data-types.c[39m ...
[K[23/82] Compiling [32mkitty/colors.c[39m ...
[K[24/82] Compiling [32m[cocoa] glfw/egl_context.c[39m ...
[K[25/82] Compiling [32mkitty/line-buf.c[39m ...
[K[26/82] Compiling [32mkitty/history.c[39m ...
[K[27/82] Compiling [32m[cocoa] glfw/cocoa_monitor.m[39m ...
[K[28/82] Compiling [32mkitty/keys.c[39m ...
[K[29/82] Compiling [32mkitty/crypto.c[39m ...
[K[30/82] Compiling [32m[cocoa] glfw/context.c[39m ...
[K[31/82] Compiling [32mkitty/font-names.c[39m ...
[K[32/82] Compiling [32mkitty/launcher/main.c[39m ...
[K[33/82] Compiling [32mkitty/key_encoding.c[39m ...
[K[34/82] Compiling [32m[cocoa] glfw/cocoa_joystick.m[39m ...
[K[35/82] Compiling [32m[cocoa] glfw/monitor.c[39m ...
[K[36/82] Compiling [32mkitty/charsets.c[39m ...
[K[37/82] Compiling [32m[cocoa] glfw/init.c[39m ...
[K[38/82] Compiling [32mkitty/launcher/single-instance.c[39m ...
[K[39/82] Compiling [32mkitty/gl.c[39m ...
[K[40/82] Compiling [32m[cocoa] glfw/vulkan.c[39m ...
[K[41/82] Compiling [32m[cocoa] glfw/osmesa_context.c[39m ...
[K[42/82] Compiling [32mkitty/cursor.c[39m ...
[K[43/82] Compiling [32m[cocoa] glfw/nsgl_context.m[39m ...
[K[44/82] Compiling [32mkitty/animation.c[39m ...
[K[45/82] Compiling [32mkitty/loop-utils.c[39m ...
[K[46/82] Compiling [32m3rdparty/ringbuf/ringbuf.c[39m ...
[K[47/82] Compiling [32mkitty/simd-string.c[39m ...
[K[48/82] Compiling [32mkitty/systemd.c[39m ...
[K[49/82] Compiling [32mkitty/child.c[39m ...
[K[50/82] Compiling [32mkitty/shlex.c[39m ...
[K[51/82] Compiling [32mkitty/macos_process_info.c[39m ...
[K[52/82] Compiling [32mkitty/kittens.c[39m ...
[K[53/82] Compiling [32m3rdparty/base64/lib/codec_choose.c[39m ...
[K[54/82] Compiling [32mkitty/hyperlink.c[39m ...
[K[55/82] Compiling [32mkitty/cursor_trail.c[39m ...
[K[56/82] Compiling [32m[cocoa] glfw/cocoa_displaylink.m[39m ...
[K[57/82] Compiling [32mkitty/png-reader.c[39m ...
[K[58/82] Compiling [32mkitty/rowcolumn-diacritics.c[39m ...
[K[59/82] Compiling [32mkitty/wcswidth.c[39m ...
[K[60/82] Compiling [32mkitty/glyph-cache.c[39m ...
[K[61/82] Compiling [32mkitty/window_logo.c[39m ...
[K[62/82] Compiling [32mkitty/fast-file-copy.c[39m ...
[K[63/82] Compiling [32m3rdparty/base64/lib/lib.c[39m ...
[K[64/82] Compiling [32m[cocoa] glfw/posix_thread.c[39m ...
[K[65/82] Compiling [32mkitty/logging.c[39m ...
[K[66/82] Compiling [32m3rdparty/base64/lib/arch/neon64/codec.c[39m ...
[K[67/82] Compiling [32m3rdparty/base64/lib/tables/tables.c[39m ...
[K[68/82] Compiling [32m3rdparty/base64/lib/arch/neon32/codec.c[39m ...
[K[69/82] Compiling [32m3rdparty/base64/lib/arch/avx/codec.c[39m ...
[K[70/82] Compiling [32m3rdparty/base64/lib/arch/ssse3/codec.c[39m ...
[K[71/82] Compiling [32m3rdparty/base64/lib/arch/sse41/codec.c[39m ...
[K[72/82] Compiling [32m3rdparty/base64/lib/arch/sse42/codec.c[39m ...
[K[73/82] Compiling [32m3rdparty/base64/lib/arch/avx2/codec.c[39m ...
[K[74/82] Compiling [32mkitty/utmp.c[39m ...
[K[75/82] Compiling [32m3rdparty/base64/lib/arch/avx512/codec.c[39m ...
[K[76/82] Compiling [32m3rdparty/base64/lib/arch/generic/codec.c[39m ...
[K[77/82] Compiling [32mkitty/cleanup.c[39m ...
[K[78/82] Compiling [32m[cocoa] glfw/monotonic.c[39m ...
[K[79/82] Compiling [32mkitty/monotonic.c[39m ...
[K[80/82] Compiling [32mkitty/simd-string-128.c[39m ...
[K[81/82] Compiling [32mkitty/simd-string-256.c[39m ...
[K[82/82] Compiling [32mkitty/gl-wrapper.c[39m ... done

[K[1/4] Linking [32mkitty/fast_data_types[39m ...
[K[2/4] Linking [32m[cocoa] kitty/glfw-cocoa[39m ...
[K[3/4] Linking [32mkittens/transfer/rsync[39m ...
[K[4/4] Linking [32mlauncher[39m ... done
encoding
unicode/utf16
kitty
container/list
crypto/internal/alias
crypto/subtle
crypto/internal/boring/sig
internal/nettrace
github.com/seancfoley/ipaddress-go/ipaddr/addrerr
github.com/seancfoley/ipaddress-go/ipaddr/addrstr
github.com/seancfoley/ipaddress-go/ipaddr/addrstrparam
github.com/shirou/gopsutil/v3/common
github.com/shoenig/go-m1cpu
golang.org/x/exp/constraints
vendor/golang.org/x/crypto/cryptobyte/asn1
vendor/golang.org/x/crypto/internal/alias
log/internal
image/color
golang.org/x/exp/slices
vendor/golang.org/x/net/dns/dnsmessage
math/rand/v2
bufio
encoding/binary
hash
crypto/internal/randutil
crypto/cipher
encoding/base32
context
os/user
github.com/bmatcuk/doublestar/v4
hash/crc32
golang.org/x/sys/unix
crypto
github.com/ALTree/bigfloat
encoding/hex
archive/tar
vendor/golang.org/x/net/route
compress/bzip2
compress/flate
database/sql/driver
encoding/base64
crypto/internal/boring
crypto/md5
internal/singleflight
internal/concurrent
crypto/rand
crypto/sha1
internal/weak
encoding/json
github.com/seancfoley/bintree/tree
net/url
os/exec
regexp/syntax
unique
encoding/xml
io/ioutil
mime
net/netip
crypto/aes
crypto/des
compress/gzip
crypto/internal/edwards25519/field
crypto/internal/nistec/fiat
embed
crypto/internal/bigmod
crypto/internal/boring/bbig
crypto/sha512
encoding/asn1
crypto/internal/edwards25519
crypto/hmac
vendor/golang.org/x/crypto/chacha20
regexp
vendor/golang.org/x/crypto/internal/poly1305
vendor/golang.org/x/crypto/hkdf
vendor/golang.org/x/sys/cpu
crypto/rc4
crypto/rsa
crypto/ed25519
crypto/sha256
vendor/golang.org/x/crypto/chacha20poly1305
vendor/golang.org/x/crypto/cryptobyte
vendor/golang.org/x/crypto/sha3
crypto/dsa
crypto/x509/internal/macos
crypto/x509/pkix
encoding/pem
crypto/internal/mlkem768
vendor/golang.org/x/text/transform
log
vendor/golang.org/x/net/http2/hpack
maps
mime/quotedprintable
net/http/internal
vendor/golang.org/x/text/unicode/norm
net/http/internal/ascii
net
os/signal
archive/zip
image
hash/adler32
vendor/golang.org/x/text/unicode/bidi
compress/zlib
golang.org/x/image/tiff/lzw
compress/lzw
image/color/palette
github.com/rwcarlsen/goexif/tiff
golang.org/x/image/bmp
golang.org/x/image/ccitt
image/internal/imageutil
image/png
golang.org/x/image/riff
image/draw
golang.org/x/image/tiff
image/jpeg
image/gif
golang.org/x/image/vp8
vendor/golang.org/x/text/secure/bidirule
howett.net/plist
github.com/rwcarlsen/goexif/exif
golang.org/x/image/vp8l
kitty/tools/utils/secrets
github.com/dlclark/regexp2/syntax
github.com/zeebo/xxh3
github.com/shirou/gopsutil/v3/internal/common
github.com/tklauser/go-sysconf
golang.org/x/image/webp
crypto/internal/nistec
github.com/disintegration/imaging
github.com/kovidgoyal/imaging
github.com/shirou/gopsutil/v3/cpu
github.com/shirou/gopsutil/v3/mem
crypto/ecdh
crypto/elliptic
github.com/edwvee/exiffix
vendor/golang.org/x/net/idna
crypto/internal/hpke
crypto/ecdsa
github.com/dlclark/regexp2
vendor/golang.org/x/net/http/httpproxy
github.com/shirou/gopsutil/v3/net
net/textproto
github.com/google/uuid
crypto/x509
github.com/seancfoley/ipaddress-go/ipaddr
github.com/alecthomas/chroma/v2
vendor/golang.org/x/net/http/httpguts
mime/multipart
github.com/shirou/gopsutil/v3/process
github.com/alecthomas/chroma/v2/styles
crypto/tls
github.com/alecthomas/chroma/v2/lexers
net/http/httptrace
net/http
kitty/tools/utils
kitty/tools/utils/paths
kitty/tools/utils/base85
kitty/tools/utils/shlex
kitty/tools/tty
kitty/tools/rsync
kitty/tools/wcswidth
kitty/tools/crypto
kitty/tools/tui/shell_integration
kitty/tools/utils/humanize
kitty/tools/utils/style
kitty/tools/cli/markup
kitty/tools/tui/sgr
kitty/tools/tui/loop
kitty/tools/cli
kitty/tools/cmd/mouse_demo
kitty/tools/tui/shortcuts
kitty/tools/config
kitty/kittens/hyperlinked_grep
kitty/kittens/query_terminal
kitty/tools/utils/shm
kitty/kittens/show_key
kitty/kittens/notify
kitty/tools/tui/readline
kitty/tools/tui
kitty/tools/utils/images
kitty/tools/tui/subseq
kitty/tools/unicode_names
kitty/kittens/clipboard
kitty/tools/cmd/update_self
kitty/tools/cmd/show_error
kitty/tools/cmd/run_shell
kitty/tools/cmd/edit_in_kitty
kitty/tools/tui/graphics
kitty/kittens/hints
kitty/kittens/ask
kitty/tools/cmd/at
kitty/tools/themes
kitty/kittens/unicode_input
kitty/tools/cmd/benchmark
kitty/kittens/icat
kitty/kittens/choose_fonts
kitty/kittens/themes
kitty/kittens/ssh
kitty/kittens/transfer
kitty/tools/cmd/pytest
kitty/kittens/diff
kitty/tools/cmd/tool
kitty/tools/cmd/completion
kitty/tools/cmd
[91miconutil not found[39m, using png2icns (without retina support) to convert the logo
Using icns type 'is32', mask 's8mk' for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_16x16.png'
Using icns type 'il32', mask 'l8mk' for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_32x32.png'
Using icns type 'ic07' (ARGB) for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_128x128.png'
Using icns type 'ic08' (ARGB) for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_256x256.png'
Using icns type 'ic09' (ARGB) for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_512x512.png'
Saved icns file to kitty/launcher/kitty.app/Contents/Resources/kitty.icns
make -C docs man
make[1]: Entering directory '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/docs'
sphinx-build -M man "." "_build" -n -q -j auto -T   
Matplotlib created a temporary cache directory at /private/tmp/nix-build-kitty-0.37.0.drv-0/matplotlib-5on768ob because the default path (/homeless-shelter/.matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
[31m/private/tmp/nix-build-kitty-0.37.0.drv-0/source/docs/changelog.rst:3577: ERROR: git commit id "8dea5b3" not recognized.[39;49;00m
[31m/private/tmp/nix-build-kitty-0.37.0.drv-0/source/docs/changelog.rst:3692: ERROR: git commit id "ad1109b" not recognized.[39;49;00m
[31m/private/tmp/nix-build-kitty-0.37.0.drv-0/source/docs/changelog.rst:3704: ERROR: git commit id "889ca77" not recognized.[39;49;00m
make[1]: Leaving directory '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/docs'
make -C docs html
make[1]: Entering directory '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/docs'
sphinx-build -M html "." "_build" -n -q -j auto -T   
Matplotlib created a temporary cache directory at /private/tmp/nix-build-kitty-0.37.0.drv-0/matplotlib-flzh2adh because the default path (/homeless-shelter/.matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
/nix/store/pmfxq5s201bi8fb4mqaqgmsxa6nrk0rb-python3.12-sphinxext-opengraph-0.9.1/lib/python3.12/site-packages/sphinxext/opengraph/socialcards.py:168: UserWarning: Glyph 10084 (\N{HEAVY BLACK HEART}) missing from font(s) Roboto Flex.
  fig.savefig(path, facecolor=None)
/nix/store/pmfxq5s201bi8fb4mqaqgmsxa6nrk0rb-python3.12-sphinxext-opengraph-0.9.1/lib/python3.12/site-packages/sphinxext/opengraph/socialcards.py:168: UserWarning: Glyph 65039 (\N{VARIATION SELECTOR-16}) missing from font(s) Roboto Flex.
  fig.savefig(path, facecolor=None)
make[1]: Leaving directory '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/docs'

[K[1/2] Compiling [32mkitty/launcher/main.c[39m ...
[K[2/2] Compiling [32mkitty/launcher/single-instance.c[39m ... done

[K[1/1] Linking [32mlauncher[39m ... done
[91miconutil not found[39m, using png2icns (without retina support) to convert the logo
Using icns type 'is32', mask 's8mk' for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_16x16.png'
Using icns type 'il32', mask 'l8mk' for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_32x32.png'
Using icns type 'ic07' (ARGB) for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_128x128.png'
Using icns type 'ic08' (ARGB) for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_256x256.png'
Using icns type 'ic09' (ARGB) for '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/logo/kitty.iconset/icon_512x512.png'
Saved icns file to kitty.app/Contents/Resources/kitty.icns
kitty
kitty/tools/tui/shell_integration
kitty/tools/cli/markup
kitty/tools/tui/loop
kitty/tools/cli
kitty/tools/config
kitty/kittens/query_terminal
kitty/tools/tui
kitty/tools/cmd/update_self
kitty/tools/cmd/run_shell
kitty/kittens/hints
kitty/kittens/ssh
kitty/kittens/transfer
kitty/kittens/icat
kitty/tools/cmd/at
kitty/kittens/diff
kitty/tools/cmd/completion
kitty.app successfully built!
buildPhase completed in 36 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-kitty-0.37.0.drv-0/ in /nix/store/3rkg1bw4v00srggd5xylycfanm3fixf7-kitty-0.37.0...
gzipping man pages under /nix/store/3rkg1bw4v00srggd5xylycfanm3fixf7-kitty-0.37.0/share/man/
patching script interpreter paths in /nix/store/3rkg1bw4v00srggd5xylycfanm3fixf7-kitty-0.37.0
stripping (with command strip and flags -S) in  /nix/store/3rkg1bw4v00srggd5xylycfanm3fixf7-kitty-0.37.0/bin
checking for references to /private/tmp/nix-build-kitty-0.37.0.drv-0/ in /nix/store/jy09br3p3h9msc07glv8pabjdg8gzhk2-kitty-0.37.0-terminfo...
patching script interpreter paths in /nix/store/jy09br3p3h9msc07glv8pabjdg8gzhk2-kitty-0.37.0-terminfo
checking for references to /private/tmp/nix-build-kitty-0.37.0.drv-0/ in /nix/store/2y1w3miigs5ws37azglvrpgihlxzxvmy-kitty-0.37.0-shell_integration...
patching script interpreter paths in /nix/store/2y1w3miigs5ws37azglvrpgihlxzxvmy-kitty-0.37.0-shell_integration
checking for references to /private/tmp/nix-build-kitty-0.37.0.drv-0/ in /nix/store/gsqp3pz5afpmmvcnss045rq28njiwsrp-kitty-0.37.0-kitten...
patching script interpreter paths in /nix/store/gsqp3pz5afpmmvcnss045rq28njiwsrp-kitty-0.37.0-kitten
stripping (with command strip and flags -S) in  /nix/store/gsqp3pz5afpmmvcnss045rq28njiwsrp-kitty-0.37.0-kitten/bin
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
substituteStream() in derivation kitty-0.37.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'kitty_tests/file_transmission.py')
python3 setup.py  test
Running under CI: False
Go packages being tested: tools/tui/graphics tools/cmd/at tools/wcswidth tools/utils kittens/hints tools/tui/loop tools/utils/base85 tools/tui/sgr tools/utils/shm kittens/diff tools/utils/humanize tools/tui/subseq tools/tui/shell_integration tools/utils/shlex tools/config tools/simdstring tools/cli kittens/hyperlinked_grep tools/unicode_names tools/tui/readline tools/rsync tools/tui kittens/transfer tools/utils/style kittens/ssh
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
test_conf_parsing (kitty_tests.options.TestConfParsing.test_conf_parsing) ... ok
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
test_shm_with_kitten (kitty_tests.shm.SHMTest.test_shm_with_kitten) ... ok
test_all_kitten_names (kitty_tests.check_build.TestBuild.test_all_kitten_names) ... ok
test_ca_certificates (kitty_tests.check_build.TestBuild.test_ca_certificates) ... skipped 'CA certificates are only tested on frozen builds'
test_docs_url (kitty_tests.check_build.TestBuild.test_docs_url) ... ok
test_exe (kitty_tests.check_build.TestBuild.test_exe) ... ok
test_filesystem_locations (kitty_tests.check_build.TestBuild.test_filesystem_locations) ... ok
test_glfw_modules (kitty_tests.check_build.TestBuild.test_glfw_modules) ... ok
test_launcher_ensures_stdio (kitty_tests.check_build.TestBuild.test_launcher_ensures_stdio) ... ok
test_loading_extensions (kitty_tests.check_build.TestBuild.test_loading_extensions) ... ok
test_loading_shaders (kitty_tests.check_build.TestBuild.test_loading_shaders) ... ok
test_completion (kitty_tests.completion.TestCompletion.test_completion) ... ok
test_layout_operations (kitty_tests.layout.TestLayout.test_layout_operations) ... ok
test_overlay_layout_operations (kitty_tests.layout.TestLayout.test_overlay_layout_operations) ... ok
test_splits (kitty_tests.layout.TestLayout.test_splits) ... ok
test_num_users (kitty_tests.utmp.UTMPTest.test_num_users) ... ok
test_file_get (kitty_tests.file_transmission.TestFileTransmission.test_file_get) ... ok
test_parse_ftc (kitty_tests.file_transmission.TestFileTransmission.test_parse_ftc) ... ok
test_rsync_hashers (kitty_tests.file_transmission.TestFileTransmission.test_rsync_hashers) ... ok
test_rsync_roundtrip (kitty_tests.file_transmission.TestFileTransmission.test_rsync_roundtrip) ... ok
test_transfer_receive (kitty_tests.file_transmission.TestFileTransmission.test_transfer_receive) ... ok
test_encode_key_event (kitty_tests.keys.TestKeys.test_encode_key_event) ... ok
test_encode_mouse_event (kitty_tests.keys.TestKeys.test_encode_mouse_event) ... ok
test_mapping (kitty_tests.keys.TestKeys.test_mapping) ... ok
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
test_elliptic_curve_data_exchange (kitty_tests.crypto.TestCrypto.test_elliptic_curve_data_exchange) ... ok
test_search_query_parser (kitty_tests.search_query_parser.TestSQP.test_search_query_parser) ... ok
test_line_edit (kitty_tests.tui.TestTUI.test_line_edit) ... ok
test_multiprocessing_spawn (kitty_tests.tui.TestTUI.test_multiprocessing_spawn) ... ok
test_mouse_selection (kitty_tests.mouse.TestMouse.test_mouse_selection) ... ok
test_desktop_notify (kitty_tests.notifications.TestNotifications.test_desktop_notify) ... [4.626] Ignoring invalid base64 encoded data in notification request
[4.627] Ignoring invalid base64 encoded data in notification request
[4.627] Ignoring invalid base64 encoded data in notification request
[4.627] Ignoring invalid base64 encoded data in notification request
[4.627] Received incomplete encoded data for notification request
[4.627] Received incomplete encoded data for notification request
[4.628] Received incomplete encoded data for notification request
[4.628] Received incomplete encoded data for notification request
[4.628] Received incomplete encoded data for notification request
[4.628] Received incomplete encoded data for notification request
[4.628] Received incomplete encoded data for notification request
[4.628] Received incomplete encoded data for notification request
ok
test_parsing_of_open_actions (kitty_tests.open_actions.TestOpenActions.test_parsing_of_open_actions) ... ok
test_basic_pty_operations (kitty_tests.ssh.SSHKitten.test_basic_pty_operations) ... ok
test_ssh_bootstrap_with_different_launchers (kitty_tests.ssh.SSHKitten.test_ssh_bootstrap_with_different_launchers) ... ok
test_ssh_connection_data (kitty_tests.ssh.SSHKitten.test_ssh_connection_data) ... ok
test_ssh_copy (kitty_tests.ssh.SSHKitten.test_ssh_copy) ... ok
test_ssh_env_vars (kitty_tests.ssh.SSHKitten.test_ssh_env_vars) ... ok
test_ssh_leading_data (kitty_tests.ssh.SSHKitten.test_ssh_leading_data) ... ok
test_ssh_login_shell_detection (kitty_tests.ssh.SSHKitten.test_ssh_login_shell_detection) ... skipped 'Skipping login shell detection as login shell is set to nologin'
test_ssh_shell_integration (kitty_tests.ssh.SSHKitten.test_ssh_shell_integration) ... ok
test_base64_streaming_decoder (kitty_tests.clipboard.TestClipboard.test_base64_streaming_decoder) ... ok
test_clipboard_write_request (kitty_tests.clipboard.TestClipboard.test_clipboard_write_request) ... ok
test_box_drawing (kitty_tests.fonts.Rendering.test_box_drawing) ... ok
test_coalesce_symbol_maps (kitty_tests.fonts.Rendering.test_coalesce_symbol_maps) ... ok
test_emoji_presentation (kitty_tests.fonts.Rendering.test_emoji_presentation) ... ok
test_fallback_font_not_last_resort (kitty_tests.fonts.Rendering.test_fallback_font_not_last_resort) ... ok
test_font_rendering (kitty_tests.fonts.Rendering.test_font_rendering) ... ok
test_shaping (kitty_tests.fonts.Rendering.test_shaping) ... ok
test_sprite_map (kitty_tests.fonts.Rendering.test_sprite_map) ... ok
test_font_selection (kitty_tests.fonts.Selection.test_font_selection) ... ok
test_bash_integration (kitty_tests.shell_integration.ShellIntegration.test_bash_integration) ... ok
test_fish_integration (kitty_tests.shell_integration.ShellIntegration.test_fish_integration) ... ERROR
test_zsh_integration (kitty_tests.shell_integration.ShellIntegration.test_zsh_integration) ... ok
test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_bash_integration) ... ok
test_fish_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_fish_integration) ... ERROR
test_zsh_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_zsh_integration) ... ok
test_os_window_size_calculation (kitty_tests.glfw.TestGLFW.test_os_window_size_calculation) ... ok
test_utf_8_strndup (kitty_tests.glfw.TestGLFW.test_utf_8_strndup) ... skipped 'Skipping test on macOS because glfw-cocoa.so is not built with backend_utils'

======================================================================
ERROR: test_fish_integration (kitty_tests.shell_integration.ShellIntegration.test_fish_integration)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.37.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 198, in test_fish_integration
    self.assert_command(pty, cmd)
    cmd = 'string match -q -- "*/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
    completions_dir = '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell-integration/fish/vendor_completions.d'
    fish_prompt = 'left>'
    pty = <kitty_tests.PTY object at 0x36804fdd0>
    q = 'left>                                                                     <right'
    right_prompt = '<right'
    self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_fish_integration>
  File "/private/tmp/nix-build-kitty-0.37.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 268, in assert_command
    pty.wait_till(lambda: pty.callbacks.last_cmd_exit_status == 0, timeout_msg=lambda: f'{pty.callbacks.last_cmd_exit_status=} != {exit_status}')
    cmd = 'string match -q -- "*/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
    exit_status = 0
    pty = <kitty_tests.PTY object at 0x36804fdd0>
    self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_fish_integration>
  File "/private/tmp/nix-build-kitty-0.37.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 404, in wait_till
    raise TimeoutError(f'Timed out: {msg}. Screen contents: \n {repr(self.screen_contents())}')
    end_time = 653446.687469708
    msg = 'pty.callbacks.last_cmd_exit_status=9223372036854775807 != 0'
    q = <function ShellIntegration.assert_command.<locals>.<lambda> at 0x117f67880>
    self = <kitty_tests.PTY object at 0x36804fdd0>
    timeout = 10
    timeout_msg = <function ShellIntegration.assert_command.<locals>.<lambda> at 0x1243a4a40>
TimeoutError: Timed out: pty.callbacks.last_cmd_exit_status=9223372036854775807 != 0. Screen contents: 
 'left>string match -q -- "*/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell\n-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"\nXDD_OK\nleft>                                                                     <right'

======================================================================
ERROR: test_fish_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_fish_integration)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.37.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 198, in test_fish_integration
    self.assert_command(pty, cmd)
    cmd = 'string match -q -- "*/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
    completions_dir = '/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell-integration/fish/vendor_completions.d'
    fish_prompt = 'left>'
    pty = <kitty_tests.PTY object at 0x3681ff740>
    q = 'left>                                                                     <right'
    right_prompt = '<right'
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_fish_integration>
  File "/private/tmp/nix-build-kitty-0.37.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 268, in assert_command
    pty.wait_till(lambda: pty.callbacks.last_cmd_exit_status == 0, timeout_msg=lambda: f'{pty.callbacks.last_cmd_exit_status=} != {exit_status}')
    cmd = 'string match -q -- "*/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
    exit_status = 0
    pty = <kitty_tests.PTY object at 0x3681ff740>
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_fish_integration>
  File "/private/tmp/nix-build-kitty-0.37.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 404, in wait_till
    raise TimeoutError(f'Timed out: {msg}. Screen contents: \n {repr(self.screen_contents())}')
    end_time = 653458.383250041
    msg = 'pty.callbacks.last_cmd_exit_status=9223372036854775807 != 0'
    q = <function ShellIntegration.assert_command.<locals>.<lambda> at 0x3681519e0>
    self = <kitty_tests.PTY object at 0x3681ff740>
    timeout = 10
    timeout_msg = <function ShellIntegration.assert_command.<locals>.<lambda> at 0x3681502c0>
TimeoutError: Timed out: pty.callbacks.last_cmd_exit_status=9223372036854775807 != 0. Screen contents: 
 'left>string match -q -- "*/private/tmp/nix-build-kitty-0.37.0.drv-0/source/shell\n-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"\nXDD_OK\nleft>                                                                     <right'

----------------------------------------------------------------------
Ran 146 tests in 39.806s

FAILED (errors=2, skipped=3)
All Go tests succeeded, ran in 41.5 seconds
[31mError[39m: Some tests failed!
make: *** [Makefile:16: test] Error 1
```
### Additional context

### Notify maintainers

@tex
@rvolosatovs
@Luflosi
@kashw2

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353489
