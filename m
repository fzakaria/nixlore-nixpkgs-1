From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyviz: init at 2.0.0a2
Date: Wed, 31 Jul 2024 11:58:13 +0000
Message-ID: <331086.rc1698387089@nixpkgs.nixlore.dev>
In-Reply-To: <331086.r2209959144@nixpkgs.nixlore.dev>
References: <331086@nixpkgs.nixlore.dev> <331086.r2209959144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331086#discussion_r1698387089
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyviz/package.nix b/pkgs/by-name/ke/keyviz/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +flutter.buildFlutterApplication rec {
> +  pname = "keyviz";
> +  version = "2.0.0a2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mulaRahul";
> +    repo = "keyviz";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
