From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtalarm: init at 2.5.1
Date: Mon, 09 Sep 2024 13:06:00 +0000
Message-ID: <337732.rc1750225440@nixpkgs.nixlore.dev>
In-Reply-To: <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
References: <337732@nixpkgs.nixlore.dev> <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337732#discussion_r1750225440
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qtalarm/package.nix b/pkgs/by-name/qt/qtalarm/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    ''
> +      runHook preInstall
> +    ''
> +    + (
> +      if stdenv.isDarwin then
> +        ''
> +          mkdir -p $out/bin
> +          mv qtalarm.app $out/bin

```suggestion
          mkdir -p $out/Applications
          mv qtalarm.app $out/Applications
```
