From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websurfx: init at 1.20.7
Date: Wed, 27 Nov 2024 03:44:51 +0000
Message-ID: <359459.rc1859795903@nixpkgs.nixlore.dev>
In-Reply-To: <359459.patch.a5865295af1a@nixpkgs.nixlore.dev>
References: <359459@nixpkgs.nixlore.dev> <359459.patch.a5865295af1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359459#discussion_r1859795903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/websurfx/package.nix b/pkgs/by-name/we/websurfx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  useFetchCargoVendor = true;
> +
> +  cargoHash = "sha256-LnMVfsKb1oTsEKmD/dDnABbWyrYC52e9ASbcMY7qXMw=";
> +
> +  meta = {
> +    description = "An open source alternative to searx";

```suggestion
    description = "Open source alternative to searx";
```
