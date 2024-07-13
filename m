From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudcompare: fix source hash
Date: Sat, 13 Jul 2024 12:52:46 +0000
Message-ID: <326801.rc1676821802@nixpkgs.nixlore.dev>
In-Reply-To: <326801.patch.444dcf383b61@nixpkgs.nixlore.dev>
References: <326801@nixpkgs.nixlore.dev> <326801.patch.444dcf383b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326801#discussion_r1676821802
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
> @@ -31,7 +31,7 @@ mkDerivation rec {
>      owner = "CloudCompare";
>      repo = "CloudCompare";
>      rev = "v${version}";
> -    hash = "sha256-KVbFGim2Nqhs5PAQiBNTmJStmnEINTeopiqqEBBniHc=";
> +    hash = "sha256-a/0lf3Mt5ZpLFRM8jAoqZer8pY1ROgPRY4dPt34Bk3E=";

hm, I've just got `sha256-J7Z8cNoH6OkNzz+PhxxRwF03g972w7YDR43KBGrsXUA=`
