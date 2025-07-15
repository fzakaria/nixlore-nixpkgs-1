From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: force C++17 for gtest
Date: Tue, 15 Jul 2025 21:24:51 +0000
Message-ID: <425468.c3075738916@nixpkgs.nixlore.dev>
In-Reply-To: <425468@nixpkgs.nixlore.dev>
References: <425468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425468#issuecomment-3075738916
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425468`
Commit: `0489ebad35fa2a8b52b43ee42a862da6519f90ae`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- mathematica
- mathematica-cuda
- open5gs

  :white_check_mark: 7 packages built:

- compactor
- dublin-traceroute
- dublin-traceroute.dev
- dublin-traceroute.lib
- libtins
- mathematica-webdoc
- mathematica-webdoc-cuda

---

Error logs: `x86_64-linux`

open5gs
<pre>  File "/nix/store/qkv35z0j589fzqpahchsbkdsmbrnnlhb-meson-1.8.2/lib/python3.13/site-packages/mesonbuild/minstall.py", line 565, in do_install
    self.install_targets(d, dm, destdir, fullprefix)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qkv35z0j589fzqpahchsbkdsmbrnnlhb-meson-1.8.2/lib/python3.13/site-packages/mesonbuild/minstall.py", line 767, in install_targets
    file_copied = self.do_copyfile(fname, outname, makedirs=(dm, outdir))
  File "/nix/store/qkv35z0j589fzqpahchsbkdsmbrnnlhb-meson-1.8.2/lib/python3.13/site-packages/mesonbuild/minstall.py", line 428, in do_copyfile
    dirmaker.makedirs(outdir, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qkv35z0j589fzqpahchsbkdsmbrnnlhb-meson-1.8.2/lib/python3.13/site-packages/mesonbuild/minstall.py", line 109, in makedirs
    self.makedirs_impl(path, exist_ok=exist_ok)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qkv35z0j589fzqpahchsbkdsmbrnnlhb-meson-1.8.2/lib/python3.13/site-packages/mesonbuild/minstall.py", line 328, in makedirs
    os.makedirs(*args, **kwargs)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "<frozen os>", line 218, in makedirs
  File "<frozen os>", line 218, in makedirs
  File "<frozen os>", line 228, in makedirs
PermissionError: [Errno 13] Permission denied: '/usr'

ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.</pre>
