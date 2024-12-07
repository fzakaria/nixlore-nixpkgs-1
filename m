From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sat, 07 Dec 2024 16:17:55 +0000
Message-ID: <362844.r2486633135@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#pullrequestreview-2486633135
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As long as it works, both in GHA's and using a local `nix-build ci -A eval.compare ...`, this LGTM!

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
