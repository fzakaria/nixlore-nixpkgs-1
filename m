From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.polyfactory: 2.18.1-unstable-2024-12-22 -> 2.19.0
Date: Mon, 17 Feb 2025 12:21:58 +0000
Message-ID: <380528.rc1958142195@nixpkgs.nixlore.dev>
In-Reply-To: <380528.patch.0e12f014f230@nixpkgs.nixlore.dev>
References: <380528@nixpkgs.nixlore.dev> <380528.patch.0e12f014f230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380528#discussion_r1958142195
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
> @@ -22,6 +22,7 @@
>    pytest-asyncio,
>    flask,
>    fastapi,
> +  stdenv,

```suggestion
```
