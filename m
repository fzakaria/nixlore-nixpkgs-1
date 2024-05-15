From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Make enableLZ4 and enableOpenSSL parameters work when set to false
Date: Wed, 15 May 2024 08:24:56 +0000
Message-ID: <311785.r2057265166@nixpkgs.nixlore.dev>
In-Reply-To: <311785@nixpkgs.nixlore.dev>
References: <311785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311785#pullrequestreview-2057265166
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If you wanted to, you could make this more robust by using `lib.enableFeature` to always set all option flags to their appropriate values, to avoid this sort of situation in future where we're not actually passing on our preference to the build system in one out of the two cases.

But since the package wasn't already doing that, it's also totally fine if you want to just fix it this way for now and consider that change out of scope.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
