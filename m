From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govers: migrate to buildGoModule
Date: Mon, 10 Jun 2024 15:02:14 +0000
Message-ID: <318229.rc1633408367@nixpkgs.nixlore.dev>
In-Reply-To: <318229.patch.66ec7f718ad9@nixpkgs.nixlore.dev>
References: <318229@nixpkgs.nixlore.dev> <318229.patch.66ec7f718ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318229#discussion_r1633408367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/govers/package.nix b/pkgs/by-name/go/govers/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  dontRenameImports = true;
> +
> +  doCheck = false; # fails, silently
> +
> +  meta = {
> +    description = "A tool for rewriting Go import paths";

```suggestion
    description = "Tool for rewriting Go import paths";
```
