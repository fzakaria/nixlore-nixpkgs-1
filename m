From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajitPackages.luatext, lua51Packages.luatext, lua52Packages.luatext, lua53Packages.luatext, lua54Packages.luatext: init at 2024-05-04
Date: Sat, 04 May 2024 13:34:02 +0000
Message-ID: <309030.c2094203177@nixpkgs.nixlore.dev>
In-Reply-To: <309030@nixpkgs.nixlore.dev>
References: <309030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309030#issuecomment-2094203177
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I merge now this is going to clash with https://github.com/NixOS/nixpkgs/pull/305799 (notably the 2nd column of csv should now be the full uri to the rockspec) but even better would be for to have luatext on luarocks.org . I propose we wait for that PR to reach master before merging this. Alternatively you could target staging but it's a bit annoying so if you can wait for 1-2 weeks for this to be merged, solution 1 is easier
