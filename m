From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {nix,lix}: add withNixDebug overrideable
Date: Fri, 29 Nov 2024 20:55:40 +0000
Message-ID: <331794.c2508657711@nixpkgs.nixlore.dev>
In-Reply-To: <331794@nixpkgs.nixlore.dev>
References: <331794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331794#issuecomment-2508657711
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing happened. I just don't like holding onto PRs that won't be merged. Eventually, we'll have to try out structured logging and performing the filtering in Nix itself. When next I need to do stdenv development, I'll do a similar process to this PR to rebuild Nix or Lix with the `NIX_DEBUG` environment variable set.
