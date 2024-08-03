From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] febio: 3.6 -> 4.7; febio-studio: 1.6.1 -> 2.7
Date: Sat, 03 Aug 2024 17:23:38 +0000
Message-ID: <331864.rc1702850261@nixpkgs.nixlore.dev>
In-Reply-To: <331864.rc1702830023@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev> <331864.rc1702830023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864#discussion_r1702850261
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "FEBio";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-RRdIOyXg4jYW76ABfJdMfVtCYMLYFdvyOI98nHXCof8=";
> +  };
> +
> +  patches = [
> +    # Fix library searching and installation
> +    (substituteAll {

Yeah, hence "unrelated" -- no expectation for you to take any action.
