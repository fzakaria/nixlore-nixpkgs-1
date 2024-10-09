From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: 2.39.4 -> 2.40.2
Date: Wed, 09 Oct 2024 00:45:58 +0000
Message-ID: <333467.c2401055916@nixpkgs.nixlore.dev>
In-Reply-To: <333467@nixpkgs.nixlore.dev>
References: <333467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333467#issuecomment-2401055916
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais the newer bcachefs-tools and old util-linux can't mount my filesystem due to a bug in util-linux that was fixed in 2.40, I was kinda hoping that I could unpin bcachefs-tools since it's already about 9 months out of date, You did mention backporting the patches in June, but that never ended up happening.

I'm fine with waiting a few extra months, but if there's any other options that would be sweet too.
