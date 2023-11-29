From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdcron: fix build by correcting a C function conflict in nokogiri
Date: Wed, 29 Nov 2023 21:48:20 +0000
Message-ID: <270725.c1832753191@nixpkgs.nixlore.dev>
In-Reply-To: <270725@nixpkgs.nixlore.dev>
References: <270725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270725#issuecomment-1832753191
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, TIL: If one wants to patch a Gem, one must set `dontBuild = false;`.  See [here](https://github.com/NixOS/nixpkgs/blob/231ffe19425544deb8da37b1362b545ef90bcb40/pkgs/development/ruby-modules/gem/default.nix#L44-L47).
