From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Fri, 23 Feb 2024 22:05:57 +0000
Message-ID: <290513.rc1501220112@nixpkgs.nixlore.dev>
In-Reply-To: <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1501220112
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +, rustc
> +, fetchFromGitHub
> +, openssl
> +, pkg-config
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cosh";
> +  version = "unstable-2024-01-27";

```suggestion
  version = "0.1-unstable-2024-01-27";
```
See https://github.com/NixOS/nixpkgs/blob/3c555dfb2b067689b4dccee0bcf046e76f4bb8ac/pkgs/README.md?plain=1#L353
