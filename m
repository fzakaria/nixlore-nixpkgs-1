From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: `\xc2\xa0` -> ` `
Date: Wed, 02 Oct 2024 13:21:19 +0000
Message-ID: <345898.c2388631856@nixpkgs.nixlore.dev>
In-Reply-To: <345898@nixpkgs.nixlore.dev>
References: <345898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345898#issuecomment-2388631856
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not a huge fan of stripping Unicode from comments and documentation where it is semantically correct, [...]

AFAIU `pkgs/data/fonts/league-spartan/default.nix` and `nixos/modules/services/web-apps/pixelfed.nix` are the only cases? They both however already miss the non-breaking space in front of the (em) dash.
