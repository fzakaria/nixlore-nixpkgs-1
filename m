From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 22 Mar 2025 10:23:23 +0000
Message-ID: <389975.rc2008741355@nixpkgs.nixlore.dev>
In-Reply-To: <389975.patch.118643975975@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.patch.118643975975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r2008741355
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    tree
> +  ];
> +
> +  unittestFlagsArray = [
> +    "-s"
> +    "tests"
> +    "-v"
> +  ];

```suggestion
```
