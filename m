From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Wed, 19 Mar 2025 12:34:07 +0000
Message-ID: <379891.r2698247245@nixpkgs.nixlore.dev>
In-Reply-To: <379891@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#pullrequestreview-2698247245
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If it's going to be bit-for-bit equivalent, that'd make an excellent test for future updates.

Maybe put it in `passthru.tests.recompile-equivalence`.

I built this a lot of different ways (`julec`, `pkgsLLVM.julec`, `pkgsStatic.julec`, `pkgsCross.aarch64-multiplatform.julec`) and it all compiled, though the errors the C++ compiler emitted made me think that _some_ of the codegen might not be tuned appropriately. Not a concern when introducing a new compiler package though.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
