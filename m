From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: 1.1.13 -> 1.1.14
Date: Wed, 19 Jun 2024 11:57:31 +0000
Message-ID: <321002.rc1646031617@nixpkgs.nixlore.dev>
In-Reply-To: <321002.patch.be91973b10d3@nixpkgs.nixlore.dev>
References: <321002@nixpkgs.nixlore.dev> <321002.patch.be91973b10d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321002#discussion_r1646031617
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -92,7 +92,7 @@ stdenvNoCC.mkDerivation rec {
>        lgpl21Only # javascriptcore and webkit
>      ];
>      mainProgram = "bun";
> -    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower ];
> +    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower diogomdp ];

Whenever adding yourself as maintainer, respect alphabetical order. I understand not everyone does that. But it's good if you do.
