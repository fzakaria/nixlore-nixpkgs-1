From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyside6-essentials: init at 6.7.0
Date: Sat, 25 Nov 2023 07:31:45 +0000
Message-ID: <269569.c1826240645@nixpkgs.nixlore.dev>
In-Reply-To: <269569@nixpkgs.nixlore.dev>
References: <269569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269569#issuecomment-1826240645
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this should be built from source instead.

Ideally, yeah.

> I have a suspicion it's already being built by the pyside6 derivation, just not getting installed properly

I agree. I was trying to find the binaries I mentioned in the original post in the `pyside6` derivation but I couldn't. I tried some other libraries including `pyside6-addons` and `pyside6-utils` but they didn't have these binaries either; except, `pyside6-essentials` did.

As a side note, I tried to build `pyside6` itself from PyPi but even that didn't include these binaries. Does it mean that the from-source `pyside6` derivation is not bugged and it's just an issue from upstream?
