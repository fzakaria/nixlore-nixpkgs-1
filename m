From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Mon, 17 Mar 2025 15:24:28 +0000
Message-ID: <390695.c2729943383@nixpkgs.nixlore.dev>
In-Reply-To: <390695@nixpkgs.nixlore.dev>
References: <390695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390695#issuecomment-2729943383
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We seem to have GitHub Actions flakiness at the same time right now, random example https://github.com/NixOS/nixpkgs/actions/runs/13903218424 - thus the backport label doesn't seem to trigger...
