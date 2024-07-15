From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: allow development with `nix develop`
Date: Mon, 15 Jul 2024 08:32:41 +0000
Message-ID: <327211.c2227963775@nixpkgs.nixlore.dev>
In-Reply-To: <327211@nixpkgs.nixlore.dev>
References: <327211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327211#issuecomment-2227963775
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still annoyed that the updater works directly on the repo files instead of a temporary copy like for the luarocks updater. This means that when I interrupt the updater, I end up with a changed generated.nix :(
