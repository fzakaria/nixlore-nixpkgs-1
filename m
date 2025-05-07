From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python313Packages.django_5: 5.1.8 -> 5.1.9
Date: Wed, 07 May 2025 23:04:08 +0000
Message-ID: <405084.c2860644908@nixpkgs.nixlore.dev>
In-Reply-To: <405084@nixpkgs.nixlore.dev>
References: <405084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405084#issuecomment-2860644908
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, it doesn't even build because of a dependency pin.
