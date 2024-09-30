From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: only set `updateScript` for `ollama`, not `ollama-{rocm,cuda}`
Date: Mon, 30 Sep 2024 00:54:19 +0000
Message-ID: <345375.c2381797028@nixpkgs.nixlore.dev>
In-Reply-To: <345375@nixpkgs.nixlore.dev>
References: <345375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345375#issuecomment-2381797028
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs-update supports a skiplist: https://github.com/nix-community/nixpkgs-update/blob/d55f27272f33975d67b13be9fa241cdea297dfb1/src/Skiplist.hs#L47
