From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagsWrapped: rewrite to use callPackage injection and be a derivation
Date: Tue, 28 May 2024 13:54:03 +0000
Message-ID: <299245.r2082865541@nixpkgs.nixlore.dev>
In-Reply-To: <299245@nixpkgs.nixlore.dev>
References: <299245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299245#pullrequestreview-2082865541
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense, the `ctagsWrapped.ctagsWrapped` incantation looks out of place and the `ctagsWrapped.overrideDerivation lib.id` fails on master. I'd probably have used a let-in for `args` instead of the fix-point, but the current solution is consistent with nixpkgs

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
