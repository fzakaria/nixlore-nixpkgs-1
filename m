From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Fri, 07 Feb 2025 06:27:33 +0000
Message-ID: <369346.rc1946016519@nixpkgs.nixlore.dev>
In-Reply-To: <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1946016519
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -1,42 +1,106 @@
> [...]
> +  };
> +  description = "P2P note-taking tool";
> +
> +  locales = fetchFromGitHub {
> +    owner = "anyproto";
> +    repo = "l10n-anytype-ts";
> +    rev = "a5c81ad55383c4e6e9bb7893ecfcb879bac87bea";
> +    sha256 = "sha256-evSB0ohHm++tZiazXRMR4vj34IfW3HIkfZ2gwsi/2dk=";

We could use `hash` here instead of `sha256`.
```suggestion
    hash = "sha256-evSB0ohHm++tZiazXRMR4vj34IfW3HIkfZ2gwsi/2dk=";
```
