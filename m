From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Fri, 23 Feb 2024 19:48:25 +0000
Message-ID: <283878.rc1501104387@nixpkgs.nixlore.dev>
In-Reply-To: <283878.patch.5d94d229fa81@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev> <283878.patch.5d94d229fa81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#discussion_r1501104387
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/single-file-cli/package.nix b/pkgs/by-name/si/single-file-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    kill $pid
> +    wait
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = {

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> meta.mainProgram must be set to the name of the executable which facilitates the primary function or purpose of the package
