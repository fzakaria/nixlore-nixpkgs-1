From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-findutils: init at 0.7.0
Date: Wed, 12 Mar 2025 22:46:10 +0000
Message-ID: <389352.rc1992395416@nixpkgs.nixlore.dev>
In-Reply-To: <389352.patch.999050ec3c26@nixpkgs.nixlore.dev>
References: <389352@nixpkgs.nixlore.dev> <389352.patch.999050ec3c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389352#discussion_r1992395416
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    description = "Rust implementation of findutils";
> +    homepage = "https://github.com/uutils/findutils";
> +    changelog = "https://github.com/uutils/findutils/releases/tag/${finalAttrs.version}";
> +    maintainers = with lib.maintainers; [ drupol ];
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    mainProgram = "find";
```
