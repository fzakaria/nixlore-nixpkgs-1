From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-sql: fix source hash
Date: Wed, 14 Aug 2024 14:01:55 +0000
Message-ID: <332824.c2288847633@nixpkgs.nixlore.dev>
In-Reply-To: <332824@nixpkgs.nixlore.dev>
References: <332824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332824#issuecomment-2288847633
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the current error I'm getting on mac, it looks to me as if this hash is indeed different on macOS:

How is the hash obtained? Is there a wrapper script that could have a platform-specific bug?

I assume the archive itself is identical on both platforms, since it is fetched from github using the same repo & revision. If so, either the hashing process or the download/copying process must have a platform-specific bug :thinking: 

I guess any bug here would likely be in the nix binary itself though, so I'd expect it to affect more packages. Maybe I'm barking up the wrong tree...
