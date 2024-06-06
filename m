From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dewduct: init at 0.2.3
Date: Thu, 06 Jun 2024 18:22:30 +0000
Message-ID: <317265.rc1630016954@nixpkgs.nixlore.dev>
In-Reply-To: <317265.patch.230ea80a39ae@nixpkgs.nixlore.dev>
References: <317265@nixpkgs.nixlore.dev> <317265.patch.230ea80a39ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317265#discussion_r1630016954
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dewduct/package.nix b/pkgs/by-name/de/dewduct/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    repo = "DewDuct";
> +    rev = finalAttrs.version;
> +    hash = "sha256-PezCs4UxlapXqDOuVJ5QNjMQtQle/DE2eBnVpMYMu54=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    src = finalAttrs.src;
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";

```suggestion
    name = "dewduct-${finalAttrs.version}";
```
