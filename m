From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 16 Aug 2024 13:47:35 +0000
Message-ID: <328980.rc1719870433@nixpkgs.nixlore.dev>
In-Reply-To: <328980.patch.6b4943ee6341@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.patch.6b4943ee6341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1719870433
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -94,6 +94,54 @@ Executing `nix-shell` will then drop you into an environment equivalent to the
> [...]
> +let
> + nixglhost-sources = pkgs.fetchFromGitHub {
> +   owner = "numtide";
> +   repo = "nix-gl-host";
> +   rev = "main";
> +   # Replace this with the hash Nix will complain about, TOFU style.
> +   hash = "";
> + };

I think this should be documented in its own chapter rather than in the R section: https://github.com/NixOS/nixpkgs/pull/264433/ (has been stale for a while, didn't get the chance to follow up) but maybe it's ok to temporarily merge this section and then replace it with a short reference when the chapter is added
