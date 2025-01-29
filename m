From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Wed, 29 Jan 2025 20:15:43 +0000
Message-ID: <375929.rc1934523466@nixpkgs.nixlore.dev>
In-Reply-To: <375929.patch.025dd66b8724@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.patch.025dd66b8724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1934523466
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      curl -Ls https://sources.debian.org/api/src/console-setup/ | jq --raw-output '.versions.[] | .version'
> +    '';
> +  };
> +
> +  meta = {
> +    description = "Console font and keymap setup program";
> +    homepage = "https://tracker.debian.org/pkg/console-setup";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Only;
```
