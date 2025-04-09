From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmoji-cli: 9.0.0 -> 9.6.0, modernize
Date: Wed, 09 Apr 2025 13:33:20 +0000
Message-ID: <397340.rc2035388345@nixpkgs.nixlore.dev>
In-Reply-To: <397340.patch.ac34ebbf149e@nixpkgs.nixlore.dev>
References: <397340@nixpkgs.nixlore.dev> <397340.patch.ac34ebbf149e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397340#discussion_r2035388345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitmoji-cli/package.nix b/pkgs/by-name/gi/gitmoji-cli/package.nix
> @@ -1,83 +1,59 @@
> [...]
> -  '';
> -
> -  passthru.tests = {
> -    version = testers.testVersion {
> -      package = finalAttrs.finalPackage;
> +  passthru = {
> +    tests = {
> +      version = testers.testVersion {

Use `versionCheckHook` instead.
