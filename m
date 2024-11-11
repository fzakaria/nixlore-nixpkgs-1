From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Mon, 11 Nov 2024 14:03:36 +0000
Message-ID: <353783.rc1836721378@nixpkgs.nixlore.dev>
In-Reply-To: <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev> <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1836721378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -1,32 +1,103 @@
> [...]
> +        "Gruntfile.js" \
> +        "package.json" \
> +        "node_modules" \
> +        "yarn.lock" \
> +        "share"
> +    do
> +        rm -r "$out/$file"
> +    done

```suggestion
    rm -r "$out/{composer.json,composer.lock,CONTRIBUTING.md,docker-compose.yml,Gruntfile.js,package.json,node_modules,yarn.lock,share}"
```
