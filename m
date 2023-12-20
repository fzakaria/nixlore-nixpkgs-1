From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: actually update to 2023.3.1
Date: Wed, 20 Dec 2023 00:13:41 +0000
Message-ID: <274163.c1863645653@nixpkgs.nixlore.dev>
In-Reply-To: <274163@nixpkgs.nixlore.dev>
References: <274163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274163#issuecomment-1863645653
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #275418.

I think the problem was mainly that I was running `nix build .#jetbrains.idea-community` instead of `nix build .#jetbrains.idea-community-src.src.src`, although the corrected PR included other changes I wouldn't have known to make too.
