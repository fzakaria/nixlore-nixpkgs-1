From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: expand proxyResolveWhileRunning's description
Date: Mon, 07 Oct 2024 21:29:53 +0000
Message-ID: <347164.rc1790900114@nixpkgs.nixlore.dev>
In-Reply-To: <347164.patch.a155c718d3a2@nixpkgs.nixlore.dev>
References: <347164@nixpkgs.nixlore.dev> <347164.patch.a155c718d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347164#discussion_r1790900114
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -849,16 +845,6 @@ in
> [...]
>  
> -      proxyResolveWhileRunning = mkOption {
> -        type = types.bool;
> -        default = false;
> -        description = ''
> -          Resolves domains of proxyPass targets at runtime
> -          and not only at start, you have to set
> -          services.nginx.resolver, too.

I think part of the reasoning here was that not resolving it at startup doesn't break nginx entirely which doesn't happen.
