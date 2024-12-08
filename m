From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Sun, 08 Dec 2024 14:52:58 +0000
Message-ID: <347965.c2526135753@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2526135753
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK after taking a look now I'm inclined to agree.
Gonna check what glibc exactly does on a mismatch to make sure we don't need a follow-up here, but other than that, I'm happy then.

EDIT: looking good, glibc seems to just fallback to the minimal C locale.
