From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Resurrect ddclient
Date: Sun, 15 Oct 2023 21:57:33 +0000
Message-ID: <261241.rc1359957083@nixpkgs.nixlore.dev>
In-Reply-To: <261241.patch.d5b573520470@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev> <261241.patch.d5b573520470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241#discussion_r1359957083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -0,0 +1,234 @@
> [...]
> +        example = "/root/nixos/secrets/ddclient.conf";
> +      };
> +
> +      protocol = mkOption {
> +        default = "dyndns2";
> +        type = str;
> +        description = lib.mdDoc ''
> +          Protocol to use with dynamic DNS provider (see https://sourceforge.net/p/ddclient/wiki/protocols).

This link is old and not updated anymore
