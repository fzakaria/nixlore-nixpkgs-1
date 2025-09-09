From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 14:00:52 +0000
Message-ID: <416086.rc2333757956@nixpkgs.nixlore.dev>
In-Reply-To: <416086.rc2332859852@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.rc2332859852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2333757956
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -45,5 +53,49 @@ in
>        {
>          inherit address prefixLength;
>        };
> +
> +    /**
> +      Converts a 48-bit MAC address into a EUI-64 IPv6 address suffix.
> +

But 6 octets are exactly 48 bit, i don't see point
