From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold 2.39 segfault on darwin
Date: Sat, 17 May 2025 20:55:09 +0000
Message-ID: <407674.c2888580025@nixpkgs.nixlore.dev>
In-Reply-To: <407674@nixpkgs.nixlore.dev>
References: <407674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407674#issuecomment-2888580025
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you say it like that, why not a treewide `s/tbb_2022_0/tbb/` (for all actually broken on darwin packages) and find out what fixes itself? I'm on mobile right now so I have no idea just how many rebuild that would entail. Just a suggestion.
