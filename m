From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: expand proxyResolveWhileRunning's description
Date: Tue, 08 Oct 2024 11:34:35 +0000
Message-ID: <347164.rc1791708076@nixpkgs.nixlore.dev>
In-Reply-To: <347164.rc1790900114@nixpkgs.nixlore.dev>
References: <347164@nixpkgs.nixlore.dev> <347164.rc1790900114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347164#discussion_r1791708076
X-GitHub-Login: SuperSandro2000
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

good point. We should mention that here otherwise it is a bit of guesswork why we need this option exactly.
