From: "jhargraveiii" <jhargraveiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudaPackages.tensorrt
Date: Mon, 17 Feb 2025 19:33:41 +0000
Message-ID: <382169.c2663944406@nixpkgs.nixlore.dev>
In-Reply-To: <382169@nixpkgs.nixlore.dev>
References: <382169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382169#issuecomment-2663944406
X-GitHub-Login: jhargraveiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking at this. I just tried the latest overlay and still get the symlink errors.

`   > ERROR: noBrokenSymlinks: the symlink /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/targets/x86_64-linux-gnu/samples points to a missing target /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/samples
       > ERROR: noBrokenSymlinks: the symlink /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/targets/x86_64-linux-gnu/include points to a missing target /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/include
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks and 0 reflexive symlinks`
