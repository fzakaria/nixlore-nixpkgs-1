From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Optimize check-maintainers-sorted workflow with sparse checkout
Date: Sun, 07 Apr 2024 18:22:21 +0000
Message-ID: <302209.r1985148104@nixpkgs.nixlore.dev>
In-Reply-To: <302209@nixpkgs.nixlore.dev>
References: <302209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302209#pullrequestreview-1985148104
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

`nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix` works fine with only `lib/` and `maintainers/`.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
