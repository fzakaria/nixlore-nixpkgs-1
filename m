From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laze: init at 0.1.35
Date: Wed, 14 May 2025 19:21:48 +0000
Message-ID: <407088.rc2089586800@nixpkgs.nixlore.dev>
In-Reply-To: <407088.patch.7224f6300c66@nixpkgs.nixlore.dev>
References: <407088@nixpkgs.nixlore.dev> <407088.patch.7224f6300c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407088#discussion_r2089586800
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laze/package.nix b/pkgs/by-name/la/laze/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-xiJz+JEF5feytwYgml+mfrarmLPntKbxCAQQvBnwAkI=";
> +
> +  meta = with lib; {
> +    description = "A fast, declarative meta build system for C/C++/Rust projects, based on Ninja, designed to handle large build matrices of highly modular projects.";
> +    homepage = "https://github.com/kaspar030/laze";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ dannixon ];
> +  };

```suggestion
  meta = {
    description = "A fast, declarative meta build system for C/C++/Rust projects, based on Ninja, designed to handle large build matrices of highly modular projects.";
    homepage = "https://github.com/kaspar030/laze";
    license = with lib.licenses; [ asl20 ];
    maintainers = with lib.maintainers; [ dannixon ];
  };
```
