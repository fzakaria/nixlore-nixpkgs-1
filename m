From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 23:23:05 +0000
Message-ID: <281437.rc1458078429@nixpkgs.nixlore.dev>
In-Reply-To: <281437.patch.a256aea2544d@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev> <281437.patch.a256aea2544d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458078429
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -28,7 +37,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/jtroo/kanata";
>      license = licenses.lgpl3Only;
>      maintainers = with maintainers; [ linj ];

Would you like to add yourself to the maintainer list?  This makes it easier for you to maintain this package.  For example, our CI will [ping][1] you when it creates a PR to bump the version.


Here is the [doc][2] and an [example][3] of doing so.

[1]: https://github.com/NixOS/nixpkgs/pull/276116
[2]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[3]: https://github.com/NixOS/nixpkgs/commit/7f10f172110477ea263d63b6c793ebd8637eed63
