From: "Golo300" <Golo300@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] container-structure-test: init at 1.18.1
Date: Fri, 14 Jun 2024 18:16:13 +0000
Message-ID: <316449.rc1640192703@nixpkgs.nixlore.dev>
In-Reply-To: <316449.patch.dd792b32bf89@nixpkgs.nixlore.dev>
References: <316449@nixpkgs.nixlore.dev> <316449.patch.dd792b32bf89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316449#discussion_r1640192703
X-GitHub-Login: Golo300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container-structure-test/package.nix b/pkgs/by-name/co/container-structure-test/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ rubenhoenle ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

```suggestion
    platforms = builtins.attrNames sources;
```
