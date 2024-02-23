From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certmonger: init at 0.79.19
Date: Fri, 23 Feb 2024 14:15:08 +0000
Message-ID: <290729.rc1500724798@nixpkgs.nixlore.dev>
In-Reply-To: <290729.patch.652b3fd3b440@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev> <290729.patch.652b3fd3b440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729#discussion_r1500724798
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmonger.nix b/nixos/modules/services/security/certmonger.nix
> @@ -0,0 +1,89 @@
> [...]
> +        # notification_destination = daemon.notice
> +        #
> +        # [selfsign]
> +        # validity_period = 1y
> +        #
> +        # [local]
> +        # validity_period = 1y
> +        #

This should be rewritten to fit description instead imo
