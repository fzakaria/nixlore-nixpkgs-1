From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 22:25:16 +0000
Message-ID: <342365.r2311151059@nixpkgs.nixlore.dev>
In-Reply-To: <342365@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#pullrequestreview-2311151059
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a computer now; I point out a couple more polish things.

Final discussion point:

>  optional: windbot support

Would be nice indeed, but probably a nightmare to build as well: https://github.com/IceYGO/windbot

We *could* bundle what comes with the edopro asset release, but that one has actual dependencies, unlike `libocgcore`, so you'd need an fhs env/nix-ld at that point.

Probably something to mark down as future work.
