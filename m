From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-unwrapped
Date: Mon, 30 Dec 2024 18:19:17 +0000
Message-ID: <366245.c2565786681@nixpkgs.nixlore.dev>
In-Reply-To: <366245@nixpkgs.nixlore.dev>
References: <366245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366245#issuecomment-2565786681
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethangillengg I'm unsure what changed, but I'm no longer getting any neovim-related build errors. The only possibly relevant change I made was adding `/nix/store` to `extra-sandbox-paths`(https://github.com/NixOS/nix/issues/4119#issuecomment-2561973914). I doubt that matters, though, because previously I was having to build with `--option sandbox false` (due to issues detailed in that thread).
