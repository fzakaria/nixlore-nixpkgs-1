From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mago: init at 0.0.9
Date: Mon, 09 Dec 2024 22:40:03 +0000
Message-ID: <363602.rc1876861654@nixpkgs.nixlore.dev>
In-Reply-To: <363602.patch.9652d1b8f82b@nixpkgs.nixlore.dev>
References: <363602@nixpkgs.nixlore.dev> <363602.patch.9652d1b8f82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363602#discussion_r1876861654
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/carthage-software/mago/releases/tag/${version}";
> +    description = "Mago is a toolchain for PHP that aims to provide a set of tools to help developers write better code";
> +    homepage = "https://github.com/carthage-software/mago";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gaelreyrol ];
> +    mainProgram = "mago";
> +  };

```suggestion
  meta = {
    changelog = "https://github.com/carthage-software/mago/releases/tag/${version}";
    description = "Mago is a toolchain for PHP that aims to provide a set of tools to help developers write better code";
    homepage = "https://github.com/carthage-software/mago";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ gaelreyrol ];
    mainProgram = "mago";
  };
```
Nit
