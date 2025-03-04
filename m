From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Tue, 04 Mar 2025 23:22:05 +0000
Message-ID: <382125.rc1980411540@nixpkgs.nixlore.dev>
In-Reply-To: <382125.rc1957148233@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.rc1957148233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1980411540
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -303,6 +305,9 @@ let
>          ++ optionals (attrs ? pythonRelaxDeps || attrs ? pythonRemoveDeps) [
>            pythonRelaxDepsHook
>          ]
> +        ++ optionals relaxBuildDeps [
> +          pythonRelaxBuildDepsHook

Fair.  :+1:
