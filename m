From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libjaylink: 0.3.1 -> 0.4
Date: Wed, 05 Feb 2025 02:02:27 +0000
Message-ID: <379195.r2594459182@nixpkgs.nixlore.dev>
In-Reply-To: <379195@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195#pullrequestreview-2594459182
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to the upstream changelog: https://gitlab.zapb.de/libjaylink/libjaylink/-/commit/e6bf01712912bffbda7643aa3aeaeb8ccc338053
meson is now supported for building. So we could consider switching the package to use that.

It looks like ofborg didn't test building any dependent packages for some reason. I locally tested openocd with this branch, and I also built flashrom and flashprog successfully.

Reviewed-by: danc86 <danc86@users.noreply.github.com>
