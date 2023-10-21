From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rt: 5.0.3 -> 5.0.5
Date: Sat, 21 Oct 2023 00:50:23 +0000
Message-ID: <262283.rc1367577434@nixpkgs.nixlore.dev>
In-Reply-To: <262283.rc1367139027@nixpkgs.nixlore.dev>
References: <262283@nixpkgs.nixlore.dev> <262283.rc1367139027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262283#discussion_r1367577434
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9222,7 +9222,7 @@ with self; {
>      propagatedBuildInputs = [ ModulePluggable Moo TypeTiny namespaceautoclean ];
>      meta = {
>        description = "Watch for changes to files, cross-platform style";
> -      license = with lib.licenses; [artistic2 ];
> +      license = with lib.licenses; [ artistic2 ];

Nah, didn't notice the commit :)
