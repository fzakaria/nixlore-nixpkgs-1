From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 2.5.2 -> 2.5.5
Date: Sun, 06 Jul 2025 13:45:41 +0000
Message-ID: <422849.c3041622545@nixpkgs.nixlore.dev>
In-Reply-To: <422849@nixpkgs.nixlore.dev>
References: <422849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422849#issuecomment-3041622545
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422849`
Commit: `0143d5369e7bb64a5e522e372f593f4518a96089`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- open5gs

  :white_check_mark: 1 package built:

- mongosh

---

Error logs: `x86_64-linux`

open5gs
<pre>  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/minstall.py", line 565, in do_install
    self.install_targets(d, dm, destdir, fullprefix)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/minstall.py", line 767, in install_targets
    file_copied = self.do_copyfile(fname, outname, makedirs=(dm, outdir))
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/minstall.py", line 428, in do_copyfile
    dirmaker.makedirs(outdir, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/minstall.py", line 109, in makedirs
    self.makedirs_impl(path, exist_ok=exist_ok)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qxxhbjhda3sm3v4j571vp2rzngcl5mi3-meson-1.8.0/lib/python3.13/site-packages/mesonbuild/minstall.py", line 328, in makedirs
    os.makedirs(*args, **kwargs)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "<frozen os>", line 217, in makedirs
  File "<frozen os>", line 217, in makedirs
  File "<frozen os>", line 227, in makedirs
PermissionError: [Errno 13] Permission denied: '/usr'

ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.</pre>
