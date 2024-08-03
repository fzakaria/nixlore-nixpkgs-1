From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Sat, 03 Aug 2024 00:46:39 +0000
Message-ID: <331598.rc1702421235@nixpkgs.nixlore.dev>
In-Reply-To: <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1702421235
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "amneziawg";
> +  version = "1.0.20240711";
> +
> +  src = fetchFromGitHub {
> +    owner = "amnezia-vpn";
> +    repo = "amneziawg-linux-kernel-module";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
