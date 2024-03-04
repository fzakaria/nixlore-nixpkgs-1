From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Mon, 04 Mar 2024 16:18:23 +0000
Message-ID: <292310.rc1511426407@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510181607@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510181607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511426407
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +
> +    `pred`
> +
> +    : Predicate that needs to succeed, otherwise `msg` is thrown
> +
> +    `msg`
> +
> +    : Message to throw in case `pred` fails

So here the (escaped) screenshot for completeness

![image](https://github.com/NixOS/nixpkgs/assets/50398876/369ea316-e514-47a3-8e07-c1f006332533)
