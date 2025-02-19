From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/pathWith: keep old typename, to avoid downstream breakage in
Date: Wed, 19 Feb 2025 03:44:38 +0000
Message-ID: <383234.r2625566261@nixpkgs.nixlore.dev>
In-Reply-To: <383234@nixpkgs.nixlore.dev>
References: <383234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383234#pullrequestreview-2625566261
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No concerns here about merging this.

> We forgot that people might depend on the type.name changing that can cause breakages.

Just so I can learn, what exactly broke: stuff in nixpkgs? Or third party repos that use nixpkgs?

Reviewed-by: jfly <jfly@users.noreply.github.com>
