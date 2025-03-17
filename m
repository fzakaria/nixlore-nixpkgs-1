From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Mon, 17 Mar 2025 13:57:25 +0000
Message-ID: <390602.r2690620277@nixpkgs.nixlore.dev>
In-Reply-To: <390602@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#pullrequestreview-2690620277
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not a very thorough review but I didn't notice any serious problems.
I do know that non-platform dependent patches are usually preferred but I know it's painful with `.so` v. `.dylib` (note that the extension is pretty much just cosmetic, Darwin is fine with `.so`).

Reviewed-by: toonn <toonn@users.noreply.github.com>
