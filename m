From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volantes-cursors: don't build on aarch64-darwin
Date: Wed, 28 Aug 2024 05:43:15 +0000
Message-ID: <337750.c2314363958@nixpkgs.nixlore.dev>
In-Reply-To: <337750@nixpkgs.nixlore.dev>
References: <337750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337750#issuecomment-2314363958
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed this on Matrix, and the argument for `broken` was that nothing fundamentally prevents this package to build on aarch64-darwin, it's just that someone needs to debug this issue (I can reproduce the build failure locally, but not the hanging)
