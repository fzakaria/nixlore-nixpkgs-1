From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-cli: init at 0.1.1
Date: Sun, 11 Aug 2024 13:14:02 +0000
Message-ID: <333198.rc1712984917@nixpkgs.nixlore.dev>
In-Reply-To: <333198.patch.a4433af2c3d1@nixpkgs.nixlore.dev>
References: <333198@nixpkgs.nixlore.dev> <333198.patch.a4433af2c3d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333198#discussion_r1712984917
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  env = {
> +    RUSTONIG_SYSTEM_LIBONIG = true;
> +  };
> +
> +  meta = {
> +    description = "CLI application for interacting with Forgejo";
> +    homepage = "https://codeberg.org/Cyborus/forgejo-cli";

```suggestion
    homepage = "https://codeberg.org/Cyborus/forgejo-cli";
    changelog = "https://codeberg.org/Cyborus/forgejo-cli/releases/tag/${src.rev}";
```
