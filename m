From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: Fix bug introduced by rewrite
Date: Tue, 08 Oct 2024 18:02:12 +0000
Message-ID: <347316.c2400498088@nixpkgs.nixlore.dev>
In-Reply-To: <347316@nixpkgs.nixlore.dev>
References: <347316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347316#issuecomment-2400498088
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the diff is small, this may not be as trivial as it seems. Multiple-output packages are pretty difficult to perfect, and I suspect this will need more extensive testing to make sure it doesn't break all dependent packages.

Also, please don't mess with OfBorg's flagging. We mere humans can't estimate rebuild counts.
