From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05]: qdigidoc: fix TSL loading, package bumps
Date: Thu, 21 Nov 2024 11:50:00 +0000
Message-ID: <357559.c2490911179@nixpkgs.nixlore.dev>
In-Reply-To: <357559@nixpkgs.nixlore.dev>
References: <357559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357559#issuecomment-2490911179
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digidoc4 e8c38b73aeb218e27163376a2d617e61a2ad9b59 compiles successfully on x86_64-linux. I can start it with `/tmp2/nixpkgs/result/bin$ ./qdigidoc4` ( `5g6aikb1qm781flbyy9l6sscqzcyq64v-qdigidoc-4.6.0/bin`), but it can not find my the "PCSC" service on my machine. I suppose this is normal. I wait until this pull request is merged, than I try again.
