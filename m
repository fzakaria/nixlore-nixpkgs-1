From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc96.singletons-base: unbreak
Date: Mon, 08 Jul 2024 11:34:47 +0000
Message-ID: <325322.c2213771995@nixpkgs.nixlore.dev>
In-Reply-To: <325322@nixpkgs.nixlore.dev>
References: <325322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325322#issuecomment-2213771995
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this override in the 9.6 specific file? Wouldn’t it make more sense to do this override once in configuration-common.nix?

> @maralorn why is hydra only running ghc 9.6. Can we also do CI runs with 9.8?

Because build capacity is limited we only build and maintain the most essential packages on the non-default ghc versions (currently 9.6). We can opt-in to more jobs for some packages if there is a good reason.
