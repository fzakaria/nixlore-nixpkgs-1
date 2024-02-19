From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] git-filter-repo: fix broken --help option
Date: Mon, 19 Feb 2024 10:40:10 +0000
Message-ID: <288999.rc1494351750@nixpkgs.nixlore.dev>
In-Reply-To: <288999.patch.f3fbb9d016f3@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev> <288999.patch.f3fbb9d016f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999#discussion_r1494351750
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
> @@ -43,6 +61,6 @@ buildPythonPackage rec {
>      description = "Quickly rewrite git repository history";
>      homepage = "https://github.com/newren/git-filter-repo";
>      license = with licenses; [ mit /* or */ gpl2Plus ];
> -    maintainers = with maintainers; [ fab ];
> +    maintainers = with maintainers; [ aiotter fab ];

This change should be a separate commit.
Adding the maintainer should be unrelated to adding the man page.
