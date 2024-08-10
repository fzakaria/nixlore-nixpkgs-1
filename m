From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alias @astrojs/language-server is still in node-packages.nix
Date: Sat, 10 Aug 2024 13:05:41 +0000
Message-ID: <333677.c2281655092@nixpkgs.nixlore.dev>
In-Reply-To: <333677@nixpkgs.nixlore.dev>
References: <333677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333677#issuecomment-2281655092
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note, this issue has affected a number of package renames, being moved from `nodePackages` to the top-level.

I'm not sure what the intended deprecation warning and/or transition period is before an outright removal?
