From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql84: 8.4.3 -> 8.4.4
Date: Thu, 30 Jan 2025 07:11:34 +0000
Message-ID: <373514.rc1935106254@nixpkgs.nixlore.dev>
In-Reply-To: <373514.patch.666b0df40984@nixpkgs.nixlore.dev>
References: <373514@nixpkgs.nixlore.dev> <373514.patch.666b0df40984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373514#discussion_r1935106254
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
> @@ -42,6 +44,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # (fetchpatch {
> +    #   url = "https://github.com/mysql/mysql-server/commit/94691ac8f5156c7e6c16a954a10bce08bd9d4a7f.patch";
> +    #   hash = "sha256-Jp5Nch1cIgjoYau9GeTQgTPwVvpFI8kMXRHN2w3CMaA=";
> +    # })
> +    # (fetchpatch {
> +    #   url = "https://github.com/mysql/mysql-server/commit/4a5c00d26f95faa986ffed7a15ee15e868e9dcf2.patch";
> +    #   hash = "sha256-MEl1lQlDYtFjHk0+S02RQFnxMr+YeFxAyNjpDtVHyeE=";
> +    # })

```suggestion
```
