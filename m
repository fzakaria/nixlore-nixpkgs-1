From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolt-workbench: init at 0.3.20
Date: Fri, 23 May 2025 21:56:36 +0000
Message-ID: <410265.rc2105470315@nixpkgs.nixlore.dev>
In-Reply-To: <410265.patch.95972a8689d1@nixpkgs.nixlore.dev>
References: <410265@nixpkgs.nixlore.dev> <410265.patch.95972a8689d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410265#discussion_r2105470315
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolt-workbench/package.nix b/pkgs/by-name/do/dolt-workbench/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # vscode likes to kill the parent so that the
> +  # gui application isn't attached to the terminal session
> +  dieWithParent = false;
> +
> +  extraPkgs =
> +    pkgs: [
> +      pkgs.unzip
> +      pkgs.autoPatchelfHook

```suggestion
      autoPatchelfHook
```
