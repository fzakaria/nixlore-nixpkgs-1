From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vistafonts`: derivation name doesn't match attribute name
Date: Fri, 11 Oct 2024 06:24:31 +0000
Message-ID: <344100.c2406635358@nixpkgs.nixlore.dev>
In-Reply-To: <344100@nixpkgs.nixlore.dev>
References: <344100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344100#issuecomment-2406635358
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the specific line in `all-packages.nix` where this occurs:

https://github.com/NixOS/nixpkgs/blob/0deb179ec11feb8070df1277129790b604a9ed62/pkgs/top-level/all-packages.nix#L27897

Compare with the `pname`:

https://github.com/NixOS/nixpkgs/blob/0deb179ec11feb8070df1277129790b604a9ed62/pkgs/data/fonts/vista-fonts/default.nix#L4

The package has no maintainers, but the last two people to touch the file in non-treewide changes were @eduardosm and @lheckemann.
