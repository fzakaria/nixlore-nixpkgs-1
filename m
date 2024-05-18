From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 20:21:08 +0000
Message-ID: <290715.rc1605892020@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605890180@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605890180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605892020
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      tests.version = lib.optionalAttrs withNode (testers.testVersion {
> +        package = finalAttrs.finalPackage;
> +      });
> +    };
> +
> +    meta = with lib; {
> +      description = "Fast, reliable, and secure dependency management for javascript";
> +      homepage = "https://classic.yarnpkg.com/";

totally forgot 😅
