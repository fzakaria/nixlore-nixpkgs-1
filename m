From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lstr: init at 0.2.0
Date: Wed, 18 Jun 2025 14:45:55 +0000
Message-ID: <417878.rc2154808189@nixpkgs.nixlore.dev>
In-Reply-To: <417878.patch.463d6bae2547@nixpkgs.nixlore.dev>
References: <417878@nixpkgs.nixlore.dev> <417878.patch.463d6bae2547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417878#discussion_r2154808189
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lstr/package.nix b/pkgs/by-name/ls/lstr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "lstr";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bgreenwell";
> +    repo = "lstr";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
