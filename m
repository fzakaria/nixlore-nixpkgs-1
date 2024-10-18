From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-analyzer: use current LLVM version
Date: Fri, 18 Oct 2024 09:03:54 +0000
Message-ID: <349410.c2421906511@nixpkgs.nixlore.dev>
In-Reply-To: <349410@nixpkgs.nixlore.dev>
References: <349410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349410#issuecomment-2421906511
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops! I thought it was the latest for some reason. I've updated it to just use `llvmPackages` now, as it seems to work fine with that (and means it should stay up to date).
