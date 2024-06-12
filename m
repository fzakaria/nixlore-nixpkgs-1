From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devcontainer: 0.60.0 -> 0.64.0 and fix build
Date: Wed, 12 Jun 2024 14:37:51 +0000
Message-ID: <319211.rc1636596920@nixpkgs.nixlore.dev>
In-Reply-To: <319211.patch.2332debd71e8@nixpkgs.nixlore.dev>
References: <319211@nixpkgs.nixlore.dev> <319211.patch.2332debd71e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319211#discussion_r1636596920
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
> @@ -1,40 +1,46 @@
> [...]
> +  version = "0.64.0";
>  
>    src = fetchFromGitHub {
>      owner = "devcontainers";
>      repo = "cli";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-/QznJhw+DYwnj/kdP6f4liJlOFhNQO0y7r4i55bJPug=";
> +    rev = "refs/tags/v${finalAttrs.version}";

What's the reason behind these changes? I have not seen any other derivation referred this way, is this from a RFC? do we have to start defining it this way?

for the rest, LGTM
