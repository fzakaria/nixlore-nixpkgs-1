From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trackma-qt
Date: Thu, 16 Nov 2023 10:50:23 +0000
Message-ID: <264239.c1814206493@nixpkgs.nixlore.dev>
In-Reply-To: <264239@nixpkgs.nixlore.dev>
References: <264239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264239#issuecomment-1814206493
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you confirm that this issue persists? I've got no issue while building it out of master (updated yesterday). (:

```
❯ nix-build -A trackma-qt                                     
these 6 paths will be fetched (4.16 MiB download, 22.37 MiB unpacked):
  /nix/store/4jldrz3gp7nzh1y231p1rcnhrfci4ipc-libimagequant-4.2.1
  /nix/store/xjsnz84v5kmmy7kjzz34613bganik919-python3.11-olefile-0.46
  /nix/store/1wzr2ar1nq983pdyjqwsqggxbvk06vv1-python3.11-pillow-10.0.1
  /nix/store/60ahi8mzg2lg1fjjpglp40zcjdj5hpkg-python3.11-pydbus-0.6.0
  /nix/store/dn4yl8yls36xd8gk5pjrm2jzyvfl0xgc-python3.11-pyinotify-0.9.6
  /nix/store/f7qn2hfdv12zqpip7y0l4bzi97sysym8-trackma-0.8.6
copying path '/nix/store/xjsnz84v5kmmy7kjzz34613bganik919-python3.11-olefile-0.46' from 'https://cache.nixos.org'...
copying path '/nix/store/60ahi8mzg2lg1fjjpglp40zcjdj5hpkg-python3.11-pydbus-0.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dn4yl8yls36xd8gk5pjrm2jzyvfl0xgc-python3.11-pyinotify-0.9.6' from 'https://cache.nixos.org'...
copying path '/nix/store/4jldrz3gp7nzh1y231p1rcnhrfci4ipc-libimagequant-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1wzr2ar1nq983pdyjqwsqggxbvk06vv1-python3.11-pillow-10.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/f7qn2hfdv12zqpip7y0l4bzi97sysym8-trackma-0.8.6' from 'https://cache.nixos.org'...
/nix/store/f7qn2hfdv12zqpip7y0l4bzi97sysym8-trackma-0.8.6
```
