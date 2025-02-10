From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add CAPTCHA support
Date: Mon, 10 Feb 2025 17:01:41 +0000
Message-ID: <380847.rc1949536442@nixpkgs.nixlore.dev>
In-Reply-To: <380847.patch.9c68d12ebaab@nixpkgs.nixlore.dev>
References: <380847@nixpkgs.nixlore.dev> <380847.patch.9c68d12ebaab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380847#discussion_r1949536442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -163,6 +163,58 @@ in
> [...]
> +          default = false;
> +          example = true;
> +          description = "Displays a CAPTCHA challenge whenever a user logs in.";
> +        };
> +
> +        requireForExternalRegistration = mkOption {
> +          type = types.bool;
> +          default = false;

This follows upstreams defaults, right?
