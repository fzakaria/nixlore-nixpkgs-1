From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: hadrian patch fix for fully_static
Date: Tue, 04 Jun 2024 14:07:35 +0000
Message-ID: <317175.r2096528912@nixpkgs.nixlore.dev>
In-Reply-To: <317175@nixpkgs.nixlore.dev>
References: <317175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317175#pullrequestreview-2096528912
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for tracking this patch down.

The commit message should use `haskell.compiler.ghc96` as prefix since it is more specific.
