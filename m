From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Tue, 03 Jun 2025 05:39:40 +0000
Message-ID: <411564.c2933541243@nixpkgs.nixlore.dev>
In-Reply-To: <411564@nixpkgs.nixlore.dev>
References: <411564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411564#issuecomment-2933541243
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nilathedragon, can you rerun the update script, and then override the extensions to remove the broken symlink? See the `extensionOverrides.nix` file for the how-to.

For `pwcalc@thilomaurer.de`, delete the `settings-importexport.ui`, and for `TeaTimer@zener.sbg.at`, delete `utilities-teatime.svg`.
