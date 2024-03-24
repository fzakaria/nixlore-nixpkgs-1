From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add meta.mainProgram
Date: Sun, 24 Mar 2024 18:43:11 +0000
Message-ID: <298653.rc1536884465@nixpkgs.nixlore.dev>
In-Reply-To: <298653.patch.a07ef204c5fd@nixpkgs.nixlore.dev>
References: <298653@nixpkgs.nixlore.dev> <298653.patch.a07ef204c5fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298653#discussion_r1536884465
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

Why to add mainProgram if pname is already `bun`?
Is this changing?
