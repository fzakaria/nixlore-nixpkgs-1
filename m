From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add meta.mainProgram
Date: Sat, 15 Feb 2025 15:09:03 +0000
Message-ID: <382325.c2660964472@nixpkgs.nixlore.dev>
In-Reply-To: <382325@nixpkgs.nixlore.dev>
References: <382325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382325#issuecomment-2660964472
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really obvious that this should give `clangd` or any other specific executable for that matter, so I'm not sure it makes sense to set `mainProgram` at all.
