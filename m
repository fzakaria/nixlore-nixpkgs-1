From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: use meilisearch_1_11 for stateVersion below 25.05
Date: Wed, 21 May 2025 09:22:52 +0000
Message-ID: <409336.c2897240904@nixpkgs.nixlore.dev>
In-Reply-To: <409336@nixpkgs.nixlore.dev>
References: <409336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409336#issuecomment-2897240904
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced additional package file `meilisearch/1_11.nix` with a simple `version` parameter inside `meilisearch/package.nix`, as hinted by @emilazy (thx!)
