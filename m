From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gflanguages: 0.6.5 -> 0.7.1
Date: Mon, 09 Dec 2024 07:10:19 +0000
Message-ID: <363092.r2487936505@nixpkgs.nixlore.dev>
In-Reply-To: <363092@nixpkgs.nixlore.dev>
References: <363092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363092#pullrequestreview-2487936505
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No breaking changes noted in the release notes for v0.7.0 or v0.7.1.

It does mention there is a Rust crate included now, which is interesting but probably should be packaged separately. It shares source data but doesn't have anything else in common with the Python package.

Reviewed-by: danc86 <danc86@users.noreply.github.com>
