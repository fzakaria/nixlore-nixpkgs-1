From: "elsirion" <elsirion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.5.1 -> 0.7.1
Date: Thu, 08 May 2025 09:01:17 +0000
Message-ID: <397967.rc2079231253@nixpkgs.nixlore.dev>
In-Reply-To: <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
References: <397967@nixpkgs.nixlore.dev> <397967.patch.c0f52c28cd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397967#discussion_r2079231253
X-GitHub-Login: elsirion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -268,9 +331,12 @@ in
>                RestrictAddressFamilies = [
>                  "AF_INET"
>                  "AF_INET6"
> +                "AF_UNIX"
> +                "AF_NETLINK"

Only `AF_NETLINK` was strictly required for iroh iirc. https://github.com/n0-computer/iroh/issues/3265
