From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.argon2: init at 1.0.2
Date: Tue, 24 Jun 2025 15:16:28 +0000
Message-ID: <418152.rc2164300562@nixpkgs.nixlore.dev>
In-Reply-To: <418152.patch.b2a585336d4e@nixpkgs.nixlore.dev>
References: <418152@nixpkgs.nixlore.dev> <418152.patch.b2a585336d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418152#discussion_r2164300562
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/argon2/default.nix b/pkgs/development/ocaml-modules/argon2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "1.0.2";
> +
> +  minimalOCamlVersion = "4.02.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Khady";
> +    repo = "ocaml-argon2";
> +    rev = version;

```suggestion
    tag = version;
```
