From: "IldenH" <IldenH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radio-cli: init at 2.3.1
Date: Mon, 29 Jul 2024 19:26:24 +0000
Message-ID: <330817.rc1695755744@nixpkgs.nixlore.dev>
In-Reply-To: <330817.patch.46cfae29076f@nixpkgs.nixlore.dev>
References: <330817@nixpkgs.nixlore.dev> <330817.patch.46cfae29076f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330817#discussion_r1695755744
X-GitHub-Login: IldenH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-cli/package.nix b/pkgs/by-name/ra/radio-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Simple radio CLI written in rust";
> +    homepage = "https://github.com/margual56/radio-cli";
> +    changelog = "https://github.com/margual56/radio-cli/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
> +    mainProgram = "radio-cli";
> +  };

```suggestion
    platforms = lib.platforms.linux;
  };
```
