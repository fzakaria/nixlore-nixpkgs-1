From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Tue, 13 Feb 2024 12:23:02 +0000
Message-ID: <286596.rc1487755825@nixpkgs.nixlore.dev>
In-Reply-To: <286596.rc1486607943@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev> <286596.rc1486607943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#discussion_r1487755825
X-GitHub-Login: vcunat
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

So we switch to this one?
https://www.knot-dns.cz/docs/3.3/singlehtml/index.html#mode-xdp-limitations
or
https://www.knot-dns.cz/docs/latest/singlehtml/index.html#mode-xdp-limitations
or perhaps extract the right major version?  :-D  (I don't have time right now)
