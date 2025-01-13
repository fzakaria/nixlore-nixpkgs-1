From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] zammad: apply fix for ZAA-2024-05
Date: Mon, 13 Jan 2025 21:12:11 +0000
Message-ID: <373275.r2547911962@nixpkgs.nixlore.dev>
In-Reply-To: <373275@nixpkgs.nixlore.dev>
References: <373275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373275#pullrequestreview-2547911962
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, I got conflicts when I tried to cherry-pick manually I did not thought the patch could be applied directly.

Builds and test succeeds on Linux x86_64. A bunch of logging is done during the test and it looks fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373275`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zammad

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
