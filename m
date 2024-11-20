From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: const can't desctruct. fix build
Date: Wed, 20 Nov 2024 05:35:31 +0000
Message-ID: <357472.r2447445768@nixpkgs.nixlore.dev>
In-Reply-To: <357472@nixpkgs.nixlore.dev>
References: <357472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357472#pullrequestreview-2447445768
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://clang.llvm.org/extra/clang-tidy/checks/portability/std-allocator-const.html confirms that this is a non‐portable pattern and that the replacement is correct.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
