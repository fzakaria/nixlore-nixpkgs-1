From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] freeipa: 4.11.0 -> 4.11.1
Date: Mon, 29 Apr 2024 16:34:15 +0000
Message-ID: <307480.r2029009784@nixpkgs.nixlore.dev>
In-Reply-To: <307480@nixpkgs.nixlore.dev>
References: <307480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307480#pullrequestreview-2029009784
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` also happy on Linux aarch64. The changelog only shows the fix for the security issue, it looks safe to merge.

https://www.freeipa.org/release-notes/4-11-1.html#detailed-changelog-since-4-11-0

Result of `nixpkgs-review pr 307480` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- freeipa

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
