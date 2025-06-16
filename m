From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Mon, 16 Jun 2025 08:57:32 +0000
Message-ID: <416733.rc2149411025@nixpkgs.nixlore.dev>
In-Reply-To: <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2149411025
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "systemd";
> +    repo = "php-systemd";
> +    rev = "22cf92a6b54ef4c5c13c301fc97d7a7b1615ee62";
> +    hash = "sha256-UhpE9QXChqKLBqutpQ2Y6neo/ULlJGNojf9DCYJfQMU=";
> +  };
> +
> +  patches = [
> +    # Add missing arginfo to surpress the warning

```suggestion
    # Add missing arginfo to supress the warning
```
