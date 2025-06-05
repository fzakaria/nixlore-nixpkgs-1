From: "b-fein" <b-fein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Thu, 05 Jun 2025 17:15:50 +0000
Message-ID: <414001.rc2129419733@nixpkgs.nixlore.dev>
In-Reply-To: <414001.rc2129160364@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev> <414001.rc2129160364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#discussion_r2129419733
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gentium/package.nix b/pkgs/by-name/ge/gentium/package.nix
> @@ -43,6 +43,7 @@ stdenvNoCC.mkDerivation rec {
>      '';
>      downloadPage = "https://software.sil.org/gentium/download/";
>      maintainers = with maintainers; [
> +      b-fein

Which commit do you refer to? I think 487ebcfd1eb1cb92e56933385ce77a2824a5dae9 edits the `gentium` package file and starts with `gentium: `. I intended to only add myself as maintainer for the new `gentium` and `gentium-book` packages rather than the old `gentium-plus` one.
