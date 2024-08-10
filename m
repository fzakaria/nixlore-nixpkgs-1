From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alias @astrojs/language-server is still in node-packages.nix
Date: Sat, 10 Aug 2024 14:52:05 +0000
Message-ID: <333677.c2282176972@nixpkgs.nixlore.dev>
In-Reply-To: <333677@nixpkgs.nixlore.dev>
References: <333677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333677#issuecomment-2282176972
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can install `astro-language-server` instead

I don't think that's the issue; the issue is that `nodePackages.*` packages seem to getting renamed/moved/whatever without going through the normal alias -> deprecated -> assertion process.
