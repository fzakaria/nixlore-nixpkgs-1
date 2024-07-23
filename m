From: "ChrisPWill" <ChrisPWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tweego: init at 2.1.1
Date: Tue, 23 Jul 2024 09:45:32 +0000
Message-ID: <326795.rc1687765517@nixpkgs.nixlore.dev>
In-Reply-To: <326795.rc1686640740@nixpkgs.nixlore.dev>
References: <326795@nixpkgs.nixlore.dev> <326795.rc1686640740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326795#discussion_r1687765517
X-GitHub-Login: ChrisPWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/tweego/package.nix b/pkgs/by-name/tw/tweego/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-1O27CiCXgrD0RC+3jrVxAiq/RnI2s1FW2/uoBAd1fF8=";
> +
> +  preBuild = ''
> +    go mod tidy
> +  '';
> +
> +  meta = {
> +    description = "Tweego is a free (gratis and libre) command line compiler for Twine/Twee story formats, written in Go.";

Thanks! I've re-ordered the commits (updating code as necessary) and implemented your suggestion. Makes a lot of sense to keep to the point.
