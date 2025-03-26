From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Wed, 26 Mar 2025 10:29:10 +0000
Message-ID: <391950.c2753927617@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2753927617
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the timeline: I'd like to get this and some of https://github.com/NixOS/nixpkgs/pull/389938#issuecomment-2746201298 into 25.05 eventually, so that we can bump minor versions directly to release-25.05 in the future already, without going through staging-25.05.

However, I don't see any breaking changes in that area, so we are not restricted by the feature freeze.
