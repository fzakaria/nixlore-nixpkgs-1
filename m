From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] androidenv: fix NDK toolchain linking issues
Date: Mon, 10 Jun 2024 19:26:33 +0000
Message-ID: <318887.r2108596474@nixpkgs.nixlore.dev>
In-Reply-To: <318887@nixpkgs.nixlore.dev>
References: <318887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318887#pullrequestreview-2108596474
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this on x86_64-linux, fixes the bug which currently still exists on 24.05
Without this the NDK basically does not work

Reviewed-by: NyCodeGHG <NyCodeGHG@users.noreply.github.com>
