From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptouch-driver: init at 1.7.0
Date: Fri, 16 Feb 2024 16:06:23 +0000
Message-ID: <289111.rc1492688805@nixpkgs.nixlore.dev>
In-Reply-To: <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
References: <289111@nixpkgs.nixlore.dev> <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289111#discussion_r1492688805
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptouch-driver/package.nix b/pkgs/by-name/pt/ptouch-driver/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  '';
> +
> +  # Comments indicate the respective
> +  # package the command is contained in.
> +  ppdFileCommands = [
> +    "rastertoptch" # ptouch-driver
> +    "gs" # ghostscript
> +    "foomatic-rip" # foomatic-db

```suggestion
    "foomatic-rip" # cups-filters
```
Since that is where we actually pull it from.
