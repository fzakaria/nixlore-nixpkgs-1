From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Mon, 04 Nov 2024 08:58:49 +0000
Message-ID: <323256.rc1827393307@nixpkgs.nixlore.dev>
In-Reply-To: <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1827393307
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -1,97 +1,125 @@
> [...]
> -, makeFontsConf
> -, gentium
> -, runCommand
> -, sile
> +{
> +  # Nix specific packaging and flake tooling
> +  darwin,
> +  fetchurl,

And `fetchurl` 3rd, after `stdenv`.
