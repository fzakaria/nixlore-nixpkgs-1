From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] haskellPackages: Pass ghc-options in generic-builder when cross-compiling
Date: Thu, 20 Jun 2024 13:34:34 +0000
Message-ID: <321255.c2180714503@nixpkgs.nixlore.dev>
In-Reply-To: <321255@nixpkgs.nixlore.dev>
References: <321255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321255#issuecomment-2180714503
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little concerned here since we don't test as much cross stuff in our Hydra jobsets. Maybe we should wait a little with this?
