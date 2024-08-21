From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.network: add support for [Network] UseDomains=
Date: Wed, 21 Aug 2024 19:54:13 +0000
Message-ID: <336371.rc1725680772@nixpkgs.nixlore.dev>
In-Reply-To: <336371.rc1725673307@nixpkgs.nixlore.dev>
References: <336371@nixpkgs.nixlore.dev> <336371.rc1725673307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336371#discussion_r1725680772
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -28,6 +29,7 @@ let
>          (assertValueOneOf "IPv6PrivacyExtensions" (boolValues ++ ["prefer-public" "kernel"]))
>          (assertValueOneOf "IPv4Forwarding" boolValues)
>          (assertValueOneOf "IPv6Forwarding" boolValues)
> +        (assertValueOneOf "UseDomains" boolValues ++ ["route"])

Thanks, missed that on my first fix. Should be fixed now & the test you suggested ran successfully :+1:
