From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 23:32:31 +0000
Message-ID: <281437.rc1458083529@nixpkgs.nixlore.dev>
In-Reply-To: <281437.rc1458078429@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev> <281437.rc1458078429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458083529
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -28,7 +37,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/jtroo/kanata";
>      license = licenses.lgpl3Only;
>      maintainers = with maintainers; [ linj ];

You can do that in this PR with two commits:

- in the first commit, you add your entry to `maintainer-list.nix`
- in the second commit, you change the current commit by adding yourself to `maintainers` list.
