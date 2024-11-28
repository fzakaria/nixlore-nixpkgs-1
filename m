From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {gst_all_1.*,python3Packages.gst-python}: 1.24.7 -> 1.24.9
Date: Thu, 28 Nov 2024 09:40:07 +0000
Message-ID: <358564.c2505669494@nixpkgs.nixlore.dev>
In-Reply-To: <358564@nixpkgs.nixlore.dev>
References: <358564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358564#issuecomment-2505669494
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed on [ofborg](https://logs..org/?key=nixos/nixpkgs.358564&attempt_id=d0db7615-b047-4990-b409-8efcb1f6e5a3)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7y70fm3fxk93jw7gq3vis25rhs2zdy8v-gst-devtools-1.24.9-dev
checking for references to /build/ in /nix/store/7y70fm3fxk93jw7gq3vis25rhs2zdy8v-gst-devtools-1.24.9-dev...
patching script interpreter paths in /nix/store/7y70fm3fxk93jw7gq3vis25rhs2zdy8v-gst-devtools-1.24.9-dev
stripping (with command strip and flags -S -p) in  /nix/store/7y70fm3fxk93jw7gq3vis25rhs2zdy8v-gst-devtools-1.24.9-dev/lib
building '/nix/store/y9d0mwwbidl2sf7nxmwn9fx2mvyars2f-gst-editing-services-1.24.9.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/2zf2rpik354s4k1gpqq923jpjw1lxvkq-gst-editing-services-1.24.9.tar.xz
source root is gst-editing-services-1.24.9
setting SOURCE_DATE_EPOCH to timestamp 1730320523 of file gst-editing-services-1.24.9/ChangeLog
Running phase: patchPhase
patching script interpreter paths in scripts/extract-release-date-from-doap-file.py
scripts/extract-release-date-from-doap-file.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qjjf7zs5n7sfhqvz52q511b2gxhxwi4w-python3-3.12.7/bin/python3"
substituteStream() in derivation gst-editing-services-1.24.9: ERROR: pattern GstFrameCompositionApi doesn't match anything in file 'ges/ges-frame-composition-meta.c'
error: builder for '/nix/store/y9d0mwwbidl2sf7nxmwn9fx2mvyars2f-gst-editing-services-1.24.9.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2zf2rpik354s4k1gpqq923jpjw1lxvkq-gst-editing-services-1.24.9.tar.xz
       > source root is gst-editing-services-1.24.9
       > setting SOURCE_DATE_EPOCH to timestamp 1730320523 of file gst-editing-services-1.24.9/ChangeLog
       > Running phase: patchPhase
       > patching script interpreter paths in scripts/extract-release-date-from-doap-file.py
       > scripts/extract-release-date-from-doap-file.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qjjf7zs5n7sfhqvz52q511b2gxhxwi4w-python3-3.12.7/bin/python3"
       > substituteStream() in derivation gst-editing-services-1.24.9: ERROR: pattern GstFrameCompositionApi doesn't match anything in file 'ges/ges-frame-composition-meta.c'
       For full logs, run 'nix-store -l /nix/store/y9d0mwwbidl2sf7nxmwn9fx2mvyars2f-gst-editing-services-1.24.9.drv'.

```
