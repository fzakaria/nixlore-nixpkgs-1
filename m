From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Wed, 13 Aug 2025 11:28:45 +0000
Message-ID: <425216.c3183420734@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3183420734
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther It appears `nix-eval-jobs` would deal with the booleans:

https://github.com/nix-community/nix-eval-jobs/blob/a579b1a416dc04d50c0dc2832e9da24b0d08dbac/src/worker.cc#L261-L280
