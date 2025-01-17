From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 8.0.1 -> 8.0.2
Date: Fri, 17 Jan 2025 15:29:07 +0000
Message-ID: <374481.c2598613031@nixpkgs.nixlore.dev>
In-Reply-To: <374481@nixpkgs.nixlore.dev>
References: <374481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374481#issuecomment-2598613031
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But Github Actions had no issue and it also worked on my device locally.

the ofborg aarch64-linux build also fails due to some tests.
Probably some flaky ones.
GitHub Actions does not build packages, it only evaluates nixpkgs
