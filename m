From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fityk,xylib: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 21:53:13 +0000
Message-ID: <370617.rc1903346288@nixpkgs.nixlore.dev>
In-Reply-To: <370617.patch.8c40a322b357@nixpkgs.nixlore.dev>
References: <370617@nixpkgs.nixlore.dev> <370617.patch.8c40a322b357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370617#discussion_r1903346288
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fityk/package.nix b/pkgs/by-name/fi/fityk/package.nix
> @@ -38,6 +42,10 @@ stdenv.mkDerivation rec {
>      swig

```suggestion
```
