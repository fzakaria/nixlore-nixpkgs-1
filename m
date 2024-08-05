From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: 0.12.1 -> 0.13.0
Date: Mon, 05 Aug 2024 22:46:58 +0000
Message-ID: <330878.rc1704697877@nixpkgs.nixlore.dev>
In-Reply-To: <330878.rc1703436177@nixpkgs.nixlore.dev>
References: <330878@nixpkgs.nixlore.dev> <330878.rc1703436177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330878#discussion_r1704697877
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ukmm/default.nix b/pkgs/tools/games/ukmm/default.nix
> @@ -6,27 +6,28 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "ukmm";
> -  version = "0.12.1";
> +  version = "0.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "NiceneNerd";
>      repo = pname;

Oh yep thanks! I forgot this was still using `pname` here.
