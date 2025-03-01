From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Sat, 01 Mar 2025 17:15:46 +0000
Message-ID: <385040.rc1976457395@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1976457395
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/common.nix b/nixos/modules/services/web-servers/h2o/common.nix
> @@ -21,16 +21,13 @@
>        <https://wiki.mozilla.org/Security/Server_Side_TLS>).
> 
>        modern
> -      : Services with clients that support TLS 1.3 & don’t need backward
> -        compatibility
> +      : Services with clients that support TLS 1.3 & don’t need backward compatibility

Docs aren‘t rendering on search.nixos.org… this is my guess as to why.
