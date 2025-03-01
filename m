From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Sat, 01 Mar 2025 16:51:09 +0000
Message-ID: <375856.c2692315782@nixpkgs.nixlore.dev>
In-Reply-To: <375856@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#issuecomment-2692315782
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/383508 is ready for review.

> Also why you are not updating `nixVersions.latest`?

That is the intent. Considering that the packaging has changed a bit I think it was good not to increment `nix` for `.latest` users yet. I think it'd be good to bump it to `_2_26` when the packaging related issues have been addressed. I think https://github.com/NixOS/nixpkgs/pull/383508 solves most of them, so we could do it in that PR or shortly after.

EDIT: not bumping to 2.25 was a mistake.
