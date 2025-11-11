From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Tue, 11 Nov 2025 06:30:40 +0000
Message-ID: <320616.c3515191697@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3515191697
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are about 4 `libjxl` users in `nixpkgs`:

```
$ git grep -F 'libhwy,' | cat
pkgs/by-name/gd/gdal/package.nix:  libhwy,
pkgs/by-name/li/libjxl/package.nix:  libhwy,
pkgs/by-name/ss/ssimulacra2/package.nix:  libhwy,
pkgs/by-name/vi/vips/package.nix:  libhwy,
```

On my system it's `gdal` (via `dav1d`) and `libjxl` (via various image readers).
