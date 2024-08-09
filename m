From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 09 Aug 2024 18:07:58 +0000
Message-ID: <328980.rc1711932716@nixpkgs.nixlore.dev>
In-Reply-To: <328980.rc1703382876@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.rc1703382876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1711932716
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -94,6 +94,43 @@ Executing `nix-shell` will then drop you into an environment equivalent to the
> [...]
> +
> + nixglhost = pkgs.callPackage "${nixglhost-sources}/default.nix" { };
> +
> +in pkgs.mkShell {
> +  buildInputs = [
> +    nixglhost
> +    pkgs.rPackages.torch
> +    pkgs.R

thanks, done with latest push!
