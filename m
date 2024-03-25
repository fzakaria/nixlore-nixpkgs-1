From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Mon, 25 Mar 2024 13:02:44 +0000
Message-ID: <296454.c2017960390@nixpkgs.nixlore.dev>
In-Reply-To: <296454@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#issuecomment-2017960390
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment. I added `meta.mainProgram` and learned from reading the docs that this affects nix run. So I tested it by running `NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#tetrio-desktop`.
It launched the app successfully
