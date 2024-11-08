From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 08 Nov 2024 12:43:50 +0000
Message-ID: <306767.c2464669674@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2464669674
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin I've added Darwin support to `harkininan`, but it was already present in `nixpkgs`, so not entirely sure about the process that led to its inclusion back then.

I think it would be good to hear thoughts from the other people you pinged re the process here - if this sort of package is not allowed anymore, then we should remove all the others.

My two cents:  This looks fine to me - it's marked `unfree`, we don't redistribute ROMs, and it's similar to other packages that have already been accepted.
