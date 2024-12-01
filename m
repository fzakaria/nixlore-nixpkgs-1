From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adw-gtk3: 5.5 -> 5.6
Date: Sun, 01 Dec 2024 05:10:18 +0000
Message-ID: <360512.rc1864738335@nixpkgs.nixlore.dev>
In-Reply-To: <360512.rc1864736225@nixpkgs.nixlore.dev>
References: <360512@nixpkgs.nixlore.dev> <360512.rc1864736225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360512#discussion_r1864738335
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adw-gtk3/package.nix b/pkgs/by-name/ad/adw-gtk3/package.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "5.6";
>  
>    src = fetchFromGitHub {
>      owner = "lassekongo83";
>      repo = "adw-gtk3";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-WW6lJmGNn+e0jXu319SSX6e6POWfdgsIeg/U1vmwy1U=";
> +    sha256 = "sha256-S/H6JGXwEgiqmcH1W+ZyHYOkk0gQtKG9Q3BiI2IjnEM=";

Sure thing. I'll take this opportunity to also use `refs/tags`.
