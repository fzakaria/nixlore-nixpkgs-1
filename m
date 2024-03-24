From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add meta.mainProgram
Date: Sun, 24 Mar 2024 19:03:40 +0000
Message-ID: <298653.rc1536888505@nixpkgs.nixlore.dev>
In-Reply-To: <298653.rc1536884465@nixpkgs.nixlore.dev>
References: <298653@nixpkgs.nixlore.dev> <298653.rc1536884465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298653#discussion_r1536888505
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -92,6 +92,7 @@ stdenvNoCC.mkDerivation rec {
>        mit # bun core
>        lgpl21Only # javascriptcore and webkit
>      ];
> +    mainProgram = "bun";

Thanks for the reference.
