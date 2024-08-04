From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-password: 0.5.6 -> 0.5.7
Date: Sun, 04 Aug 2024 20:05:19 +0000
Message-ID: <327783.rc1703376589@nixpkgs.nixlore.dev>
In-Reply-To: <327783.patch.82ae6aac2b63@nixpkgs.nixlore.dev>
References: <327783@nixpkgs.nixlore.dev> <327783.patch.82ae6aac2b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327783#discussion_r1703376589
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nova-password/package.nix b/pkgs/by-name/no/nova-password/package.nix
> @@ -5,17 +5,17 @@
> [...]
>      owner = "sapcc";
>      repo = "nova-password";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-pBew5c+wlXwMLDjgwwdOSUyTxPGpa9AwbhZni8FfTsQ=";
> +    hash = "sha256-tjjP+LmYaqpzmTk3tgFqZlG1KEeAkfI7RxzSm97jWVU=";
>    };
>  
>    # The repo contains vendored dependencies

```suggestion
```

Not anymore since https://github.com/sapcc/nova-password/commit/4e80400d2ec931b101cda4e5e885754e6e9022f5
