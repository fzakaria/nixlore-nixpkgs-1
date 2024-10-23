From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsh-nix-shell default.nix
Date: Wed, 23 Oct 2024 06:32:29 +0000
Message-ID: <347938.rc1811961245@nixpkgs.nixlore.dev>
In-Reply-To: <347938.patch.1c44e546e25b@nixpkgs.nixlore.dev>
References: <347938@nixpkgs.nixlore.dev> <347938.patch.1c44e546e25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347938#discussion_r1811961245
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-nix-shell/default.nix b/pkgs/shells/zsh/zsh-nix-shell/default.nix
> @@ -14,16 +14,16 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Z6EYQdasvpl1P78poj9efnnLj7QQg13Me8x1Ryyw+dM=";
>    };
>  
> -  strictDeps = true;

Why is this removed?
