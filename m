From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "llvmPackages.clangUseLLVM: add --undefined-version by default"
Date: Mon, 02 Sep 2024 21:35:14 +0000
Message-ID: <339036.c2325318693@nixpkgs.nixlore.dev>
In-Reply-To: <339036@nixpkgs.nixlore.dev>
References: <339036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339036#issuecomment-2325318693
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it seems better to silence this on a package‐by‐package basis, though I don’t know how large the expected breakage is. Probably most packages don’t have version scripts?

On a more meta level, you might want to add yourself to the LLVM code owners list? Though I can understand not wanting to get even more GitHub notifications.
