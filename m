From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules/generic-builder.nix: add packageIndexUrl argument
Date: Sun, 24 Nov 2024 15:42:42 +0000
Message-ID: <358686.r2456740575@nixpkgs.nixlore.dev>
In-Reply-To: <358686@nixpkgs.nixlore.dev>
References: <358686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358686#pullrequestreview-2456740575
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea seems good! I think we should figure out what to call it, though. Where did you get package index from? In `cabal.project` it seems to be called (package) repostory: <https://cabal.readthedocs.io/en/stable/cabal-project-description-file.html#cfg-field-active-repositories>.
