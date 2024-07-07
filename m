From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Sun, 07 Jul 2024 12:27:52 +0000
Message-ID: <318712.rc1667683616@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1667683616
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +in
> +{
> +  ipv6 = {
> +    /**
> +      Creates an `IPv6Address` object from an IPv6 address as a string. If
> +      the prefix length is omitted, it defaults to 64. The parser is limited
> +      to the first two versions of IPv6 addresses addressed in RFC 4291.
> +      The form "x:x:x:x:x:x:d.d.d.d" is not yet implemented. Addresses are

>       The form "x:x:x:x:x:x:d.d.d.d" is not yet implemented.

We probably want to be more explicit and say The form... won't be implemented.
