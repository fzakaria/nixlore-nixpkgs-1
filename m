From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Mon, 24 Mar 2025 18:26:49 +0000
Message-ID: <391402.rc2010721768@nixpkgs.nixlore.dev>
In-Reply-To: <391402.rc2010718274@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.rc2010718274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2010721768
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -71,11 +94,21 @@ lib.makeExtensible (self: {
> [...]
>  
> -  lix_2_91 = (
> -    common rec {
> +    nix-eval-jobs = {
> +      version = "2.90.0";
> +      src = fetchgit {
> +        url = "https://git.lix.systems/lix-project/nix-eval-jobs.git";
> +        # https://git.lix.systems/lix-project/nix-eval-jobs/commits/branch/release-2.90

okay im just going to do it, it will take 5 mins.
