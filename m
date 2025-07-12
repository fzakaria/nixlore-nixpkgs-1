From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-applets: backport upstream bugfix
Date: Sat, 12 Jul 2025 14:33:17 +0000
Message-ID: <424604.rc2202694345@nixpkgs.nixlore.dev>
In-Reply-To: <424604.patch.e7e4299e2bee@nixpkgs.nixlore.dev>
References: <424604@nixpkgs.nixlore.dev> <424604.patch.e7e4299e2bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424604#discussion_r2202694345
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  fetchpatch,

```suggestion
  fetchpatch2,
```
