From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove usage of deprecated apple_sdk frameworks
Date: Sat, 19 Apr 2025 03:23:36 +0000
Message-ID: <398707.c2816495371@nixpkgs.nixlore.dev>
In-Reply-To: <398707@nixpkgs.nixlore.dev>
References: <398707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398707#issuecomment-2816495371
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've compared intermediates for aarch64-linux before and after this patch. The differences are:

- nixpkgs-manual and release-checks - which is expected;
- lixPackageSets.*.Security - gone (I believe also expected).

That's it. So for aarch64-linux, I believe we have a proof that this change is a no-op.
