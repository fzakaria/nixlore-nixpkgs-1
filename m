From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Wed, 05 Mar 2025 17:17:47 +0000
Message-ID: <282798.c2701584735@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2701584735
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I picked up the `fetchCargoVendor` part of the PR in https://github.com/NixOS/nixpkgs/pull/387337.

This way we can solve the issue quicker, without having to figure out what's the simplest and/or best implementation for `importCargoLock`.
