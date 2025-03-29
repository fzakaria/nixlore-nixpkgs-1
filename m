From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xcp: clean up & enable tests
Date: Sat, 29 Mar 2025 00:38:39 +0000
Message-ID: <393743.rc2019627740@nixpkgs.nixlore.dev>
In-Reply-To: <393743.patch.073093c6eebf@nixpkgs.nixlore.dev>
References: <393743@nixpkgs.nixlore.dev> <393743.patch.073093c6eebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393743#discussion_r2019627740
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
> @@ -2,30 +2,44 @@
> [...]
> +    "test_no_perms"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
>      description = "Extended cp(1)";
>      homepage = "https://github.com/tarka/xcp";

```suggestion
    homepage = "https://github.com/tarka/xcp";
    changelog = "https://github.com/tarka/xcp/releases/tag/v${finalAttrs.version}";
```
