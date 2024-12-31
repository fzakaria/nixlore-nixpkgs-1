From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clazy: 1.12 -> 1.13
Date: Tue, 31 Dec 2024 14:27:12 +0000
Message-ID: <369681.rc1900137775@nixpkgs.nixlore.dev>
In-Reply-To: <369681.rc1900135550@nixpkgs.nixlore.dev>
References: <369681@nixpkgs.nixlore.dev> <369681.rc1900135550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369681#discussion_r1900137775
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -5,17 +5,19 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "KDE";
>      repo = "clazy";
> -    rev = "v${version}";
> -    sha256 = "sha256-Fex0BAmCZUYcNJriHHt/QPi5IgSH/yhnpGCFFZMMD/g=";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-cNckRQ3+9HjJ1xYIDkosEP7K66+G0J3K9wt4OWLokLs=";

Sure, done.
