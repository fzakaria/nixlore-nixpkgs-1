From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sat, 11 Jan 2025 14:18:23 +0000
Message-ID: <372911.rc1912057736@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1912057736
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      inherit (nixosTests) gokapi;
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Lightweight selfhosted Firefox Send alternative without public upload. AWS S3 supported";
> +    homepage = "https://github.com/Forceu/Gokapi";

```suggestion
    homepage = "https://github.com/Forceu/Gokapi";
    changelog = "https://github.com/Forceu/Gokapi/releases/tag/v${version}";
```
