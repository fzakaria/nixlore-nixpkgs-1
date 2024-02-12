From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Mon, 12 Feb 2024 18:34:58 +0000
Message-ID: <286596.rc1486607943@nixpkgs.nixlore.dev>
In-Reply-To: <286596.patch.ec89463a6112@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev> <286596.patch.ec89463a6112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#discussion_r1486607943
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -142,20 +169,53 @@ let
> [...]
> +        description = ''
> +          Extends the systemd unit with permissions to allow for the use of
> +          the eXpress Data Path (XDP).
> +
> +          ::: {.note}
> +            Make sure to read up on functional [limitations](https://www.knot-dns.cz/docs/3.3/html/operation.html#id21)
> +            when running in XDP mode.
> +          :::

The link pins the 3.3 release, since the anchor jumps between release series.
