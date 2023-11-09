From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skawarePackages.tipidee: init at 0.0.1.0
Date: Thu, 09 Nov 2023 09:25:10 +0000
Message-ID: <266427.rc1387715220@nixpkgs.nixlore.dev>
In-Reply-To: <266427.patch.01a679a3a182@nixpkgs.nixlore.dev>
References: <266427@nixpkgs.nixlore.dev> <266427.patch.01a679a3a182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266427#discussion_r1387715220
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/tipidee/default.nix b/pkgs/development/skaware-packages/tipidee/default.nix
> @@ -0,0 +1,40 @@
> +{ skawarePackages }:
> +
> +with skawarePackages;
> +
> +buildPackage {
> +  pname = "tipidee";
> +  version = "0.0.1.0";
> +  sha256 = "sha256-rKi9IX9CcRhY4n44i2vDom9MIeuGxRAHF7u0C3nNvFU=";

```suggestion
  hash = "sha256-rKi9IX9CcRhY4n44i2vDom9MIeuGxRAHF7u0C3nNvFU=";
```
