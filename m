From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relagit: init at 0.16.11
Date: Wed, 04 Mar 2026 02:21:57 +0000
Message-ID: <400061.rc2881446705@nixpkgs.nixlore.dev>
In-Reply-To: <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
References: <400061@nixpkgs.nixlore.dev> <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400061#discussion_r2881446705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relagit/package.nix b/pkgs/by-name/re/relagit/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    copyDesktopItems
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 2;

```suggestion
    fetcherVersion = 3;
```
