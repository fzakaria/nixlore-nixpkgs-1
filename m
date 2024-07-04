From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oboete: init at 0.1.2
Date: Thu, 04 Jul 2024 14:35:10 +0000
Message-ID: <324537.rc1665796982@nixpkgs.nixlore.dev>
In-Reply-To: <324537.patch.90207169c582@nixpkgs.nixlore.dev>
References: <324537@nixpkgs.nixlore.dev> <324537.patch.90207169c582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324537#discussion_r1665796982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  wrapGAppsHook3,
> +  libxkbcommon,
> +  sqlite,
> +  vulkan-loader,
> +  stdenv,
> +  darwin,

```suggestion
```
