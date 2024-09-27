From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotube: add aarch64 support
Date: Fri, 27 Sep 2024 09:36:42 +0000
Message-ID: <344837.rc1778330958@nixpkgs.nixlore.dev>
In-Reply-To: <344837.rc1778307260@nixpkgs.nixlore.dev>
References: <344837@nixpkgs.nixlore.dev> <344837.rc1778307260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344837#discussion_r1778330958
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -75,12 +76,20 @@ let
> [...]
> +
> +    else
> +      "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA=";
> +
>    linux = stdenv.mkDerivation {
>      inherit pname version meta;
>  
>      src = fetchArtifact {

I suggest you change it. Squash all thing into one commit by the way.
