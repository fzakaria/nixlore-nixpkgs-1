From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.2.4 -> 4.3.1
Date: Fri, 11 Dec 2026 15:06:44 +0000
Message-ID: <600769.rc4889551213@nixpkgs.nixlore.dev>
In-Reply-To: <600769.rc4888829997@nixpkgs.nixlore.dev>
References: <600769@nixpkgs.nixlore.dev> <600769.rc4888829997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600769#discussion_r4889551213
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          --bash completions/bear.bash \
>          --fish completions/bear.fish \
>          --zsh completions/_bear
> +      install -Dm644 completions/bear.elv $out/share/elvish/lib/bear.elv

we shouldn't? bear 4.3.x added elvish support
