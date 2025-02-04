From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golink: 0-unstable-2024-01-26 -> 1.0.0
Date: Tue, 04 Feb 2025 02:11:23 +0000
Message-ID: <378928.rc1940381368@nixpkgs.nixlore.dev>
In-Reply-To: <378928.rc1940105812@nixpkgs.nixlore.dev>
References: <378928@nixpkgs.nixlore.dev> <378928.rc1940105812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378928#discussion_r1940381368
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golink/package.nix b/pkgs/by-name/go/golink/package.nix
> @@ -6,17 +6,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "tailscale";
>      repo = "golink";
> -    # https://github.com/tailscale/golink/issues/104
> -    rev = "d9de913fb174ec2569a15b6e2dbe5cb6e4a0a853";
> -    hash = "sha256-w6jRbajEQkOrBqxDnQreSmSB5DNL9flWjloShiIBM+M=";
> +    rev = "refs/tags/v${version}";

Done.
