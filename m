From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-analyzer: use current LLVM version
Date: Fri, 18 Oct 2024 02:09:25 +0000
Message-ID: <349410.c2421088991@nixpkgs.nixlore.dev>
In-Reply-To: <349410@nixpkgs.nixlore.dev>
References: <349410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349410#issuecomment-2421088991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason to use LLVM 17 specifically here? The current default on most platforms is 18 and we have 19.
