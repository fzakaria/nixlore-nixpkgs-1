From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Mon, 22 Apr 2024 06:01:48 +0000
Message-ID: <296686.c2068553982@nixpkgs.nixlore.dev>
In-Reply-To: <296686@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#issuecomment-2068553982
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I missed that, sorry
Last time I tried the tests locally they worked on my machine
@LeSuisse could you take a look?

EDIT: still builds for me, no idea what's wrong.
The error in OfBorg is `/nix/store/zykyv2faxz6s1l2pdn6i7i5hb5r5wri6-stdenv-linux/setup: line 1582: fixup-yarn-lock: command not found`
