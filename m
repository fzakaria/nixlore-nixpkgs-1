From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 10.1.1 -> 10.1.3
Date: Thu, 03 Oct 2024 05:41:30 +0000
Message-ID: <346011.rc1785657227@nixpkgs.nixlore.dev>
In-Reply-To: <346011.patch.ae5064f6cead@nixpkgs.nixlore.dev>
References: <346011@nixpkgs.nixlore.dev> <346011.patch.ae5064f6cead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346011#discussion_r1785657227
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
> @@ -21,11 +21,18 @@ rustPlatform.buildRustPackage {
>      owner = "erebe";
>      repo = "wstunnel";
>      rev = "v${version}";
> -    hash = "sha256-qEWIyQkLRrmTH40S96hj8JXFz/VJChIbg8qEQc938nI=";
> +    hash = "sha256-mrCDx9f+EeA6McRc1s9YwYL4RHKSla10fxXZc1WYPio=";
>    };
>  
>    cargoHash = "sha256-3b+pX/qQuhOY1OYr+CfT5wtiJcEJ8CJJsQZ4QOcYv74=";

Maybe the old hash can be removed?
