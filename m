From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] doc/neovim: better document the wrappers
Date: Fri, 17 Jan 2025 21:48:49 +0000
Message-ID: <373805.c2599271306@nixpkgs.nixlore.dev>
In-Reply-To: <373805@nixpkgs.nixlore.dev>
References: <373805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373805#issuecomment-2599271306
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk i wanted to check the endresult by doing `doc$ nix-build && firefox result/share/doc/nixpkgs/manual.html` but clicking on the section led to 404.
Looking at the doc's doc (sic), I learned about the `devmode` command. Clicking http://127.0.0.1:8080/share/doc/nixpkgs/index.html#chap-language-support ends up with `Cannot GET /share/doc/nixpkgs/index.html`. Did I do something wrong ?

@khaneliman thanks for review. I've merged I think almost all of your comments. I think it's ready to go (we can squash from the UI).
