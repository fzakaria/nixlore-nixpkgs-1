From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: fix build error from typo
Date: Fri, 14 Mar 2025 05:56:12 +0000
Message-ID: <389686.rc1994898597@nixpkgs.nixlore.dev>
In-Reply-To: <389686.rc1994507369@nixpkgs.nixlore.dev>
References: <389686@nixpkgs.nixlore.dev> <389686.rc1994507369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389686#discussion_r1994898597
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -795,7 +795,7 @@ in
>                attrNames oauth2Cfg.scopeMaps
>              )
>            ))
> -          ++ (optionals (cfg.provision.extraJsonFile == null) (
> +          ++ (optional (cfg.provision.extraJsonFile == null) (

Probably!
