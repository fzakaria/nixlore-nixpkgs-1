From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: weekly.2023.19 -> weekly.2023.42
Date: Tue, 17 Oct 2023 18:21:45 +0000
Message-ID: <261670.c1766936910@nixpkgs.nixlore.dev>
In-Reply-To: <261670@nixpkgs.nixlore.dev>
References: <261670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261670#issuecomment-1766936910
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have made the same changes locally but when I try to build it with `nix-build -A vlang`. I got this:

Are you on Linux or Darwin? Also what is the output of:

`nix-shell -p nix-info --run "nix-info -m"`
