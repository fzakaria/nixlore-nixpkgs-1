From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.2.6 -> 0.3.0
Date: Tue, 16 Apr 2024 13:43:13 +0000
Message-ID: <304545.rc1567389317@nixpkgs.nixlore.dev>
In-Reply-To: <304545.rc1567382677@nixpkgs.nixlore.dev>
References: <304545@nixpkgs.nixlore.dev> <304545.rc1567382677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304545#discussion_r1567389317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -21,16 +21,17 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "riverwm";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "river";
>      repo = "river";
> -    rev = "refs/tags/v${finalAttrs.version}";

I suspected that it was not, but I was wrong. I added it back and the derivation is not affected.
