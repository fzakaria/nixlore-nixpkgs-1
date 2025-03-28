From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update unstructured
Date: Fri, 28 Mar 2025 01:43:41 +0000
Message-ID: <365635.rc2017796373@nixpkgs.nixlore.dev>
In-Reply-To: <365635.rc2017051487@nixpkgs.nixlore.dev>
References: <365635@nixpkgs.nixlore.dev> <365635.rc2017051487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365635#discussion_r2017796373
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unstructured-api/default.nix b/pkgs/servers/unstructured-api/default.nix
> @@ -13,20 +13,140 @@ let
>      packages:
>      with packages;
>      [
> -      unstructured-api-tools
> -      unstructured
> -      pydantic
> +      aiofiles

If i remember correctly, i just took the dependencies of upstream as is at that time. It could be that i made a mistake.
