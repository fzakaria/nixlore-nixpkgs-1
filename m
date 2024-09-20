From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [gnome] updates and fixes for gnome 47 and gcc 14
Date: Fri, 20 Sep 2024 04:33:42 +0000
Message-ID: <343127.c2362796380@nixpkgs.nixlore.dev>
In-Reply-To: <343127@nixpkgs.nixlore.dev>
References: <343127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343127#issuecomment-2362796380
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you revert https://github.com/NixOS/nixpkgs/pull/343127/commits/f97b3fe420708c621059ee61b21b1faa06944499? Then please add extensions for gnome47 to `gnomeExtensions` set:

https://github.com/NixOS/nixpkgs/blob/b7a0ca2c5b62ccab2b20b4ac148b4275d32b9647/pkgs/desktops/gnome/extensions/default.nix#L69

~~I will update and fetch gnome47 extensions on #335820~~ I will create a seperate pr targeting gnome branch
