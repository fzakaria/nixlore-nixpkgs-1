From: "thdxr" <thdxr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Thu, 26 Jun 2025 13:58:22 +0000
Message-ID: <419604.c3008600951@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3008600951
X-GitHub-Login: thdxr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i think what's adding to the difficulty is we have our cloud stuff in the same repo. opencode itself does not use sharp it's the remote stuff that does

i'm wondering of `bun install --filter=opencode` would successfully just install packages for opencode itself
