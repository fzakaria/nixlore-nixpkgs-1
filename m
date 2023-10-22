From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: init at v0.4.2
Date: Sun, 22 Oct 2023 21:26:38 +0000
Message-ID: <262602.rc1367972118@nixpkgs.nixlore.dev>
In-Reply-To: <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
References: <262602@nixpkgs.nixlore.dev> <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262602#discussion_r1367972118
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "bergercookie";
> +    repo = "asm-lsp";
> +    rev = "v${version}";
> +    hash = "sha256-jVWZ0eOivDnpyo6BYef40tnl8roRbfXhA4eZ/Sx0VbU=";

```suggestion
    hash = "sha256-EGgYOU6y23ULjnMGNjYhgF0JMPgvRuQ4UOWqwJxhBpU=";
```
