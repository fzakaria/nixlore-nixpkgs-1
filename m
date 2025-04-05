From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Sat, 05 Apr 2025 16:46:20 +0000
Message-ID: <383528.r2744938775@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#pullrequestreview-2744938775
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, afaict we should do this.

Of course because of whitespace this is a set rebuild. Maybe we can be on the lookout when there is a good moment to merge it.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
