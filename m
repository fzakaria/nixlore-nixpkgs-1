From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laze: init at 0.1.35
Date: Wed, 14 May 2025 19:21:15 +0000
Message-ID: <407088.rc2089586225@nixpkgs.nixlore.dev>
In-Reply-To: <407088.patch.7224f6300c66@nixpkgs.nixlore.dev>
References: <407088@nixpkgs.nixlore.dev> <407088.patch.7224f6300c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407088#discussion_r2089586225
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laze/package.nix b/pkgs/by-name/la/laze/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "laze";
> +  version = "0.1.35";
> +
> +  src = fetchFromGitHub {
> +    owner = "kaspar030";
> +    repo = "laze";
> +    rev = "${version}";

```suggestion
    tag = finalAttrs.version;
```
