From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Fix error message for disallowed unfree packages
Date: Sat, 13 Apr 2024 05:49:02 +0000
Message-ID: <303148.r1999050567@nixpkgs.nixlore.dev>
In-Reply-To: <303148@nixpkgs.nixlore.dev>
References: <303148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303148#pullrequestreview-1999050567
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

PR's motivation is pretty self-evident, we use `lib.getName` in the predicate hence should also use it to actually provide the string for the error.

Thank you for the fix!

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
