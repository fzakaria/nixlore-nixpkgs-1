From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: Install shell completions
Date: Wed, 01 May 2024 18:26:13 +0000
Message-ID: <308055.rc1586611663@nixpkgs.nixlore.dev>
In-Reply-To: <308055.rc1586298973@nixpkgs.nixlore.dev>
References: <308055@nixpkgs.nixlore.dev> <308055.rc1586298973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308055#discussion_r1586611663
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vrc-get/default.nix b/pkgs/tools/misc/vrc-get/default.nix
> @@ -22,4 +22,11 @@ rustPlatform.buildRustPackage rec {
>      maintainers = with maintainers; [ bddvlpr ];
>      mainProgram = "vrc-get";
>    };
> +
> +  postInstall = ''

> The other idea I'm thinking is that when cross-compiling it could depend on the native version of itself for completions. That should always work.

Good, you got my another point in below issue 🙃
