From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Thu, 03 Apr 2025 11:59:56 +0000
Message-ID: <382125.rc2026850806@nixpkgs.nixlore.dev>
In-Reply-To: <382125.rc1980542529@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.rc1980542529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r2026850806
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -363,6 +373,9 @@ let
>          ++ nativeBuildInputs
>          ++ build-system;
>  
> +      # pythonRelaxBuildDepsHook expects attrs in JSON
> +      __structuredAttrs = relaxBuildDeps;
> +

Oops, sorry I meant to remove it and forgot  :sweat:
