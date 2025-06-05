From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Thu, 05 Jun 2025 15:45:14 +0000
Message-ID: <414001.rc2129160364@nixpkgs.nixlore.dev>
In-Reply-To: <414001.patch.8aad240124d0@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev> <414001.patch.8aad240124d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#discussion_r2129160364
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gentium/package.nix b/pkgs/by-name/ge/gentium/package.nix
> @@ -43,6 +43,7 @@ stdenvNoCC.mkDerivation rec {
>      '';
>      downloadPage = "https://software.sil.org/gentium/download/";
>      maintainers = with maintainers; [
> +      b-fein

Wrong file edited. Also commit message should start with `gentium-plus:`
