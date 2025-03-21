From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redlib: 0.35.1-unstable-2024-11-27 -> 0.36.0
Date: Fri, 21 Mar 2025 10:46:12 +0000
Message-ID: <391466.r2705496636@nixpkgs.nixlore.dev>
In-Reply-To: <391466@nixpkgs.nixlore.dev>
References: <391466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391466#pullrequestreview-2705496636
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It builds and works, but for some reason still shows v0.35.1 in `http://127.0.0.1:8080/info`. Something like this was already reported upstream for a older release [here](https://github.com/redlib-org/redlib/issues/71).

But I don't think that either the failing test or this should be a blocker for a merge.

Reviewed-by: bpeetz <bpeetz@users.noreply.github.com>
