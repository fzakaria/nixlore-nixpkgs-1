From: "whitfieldts" <whitfieldts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wyoming: 1.4.0 -> 1.4.2
Date: Tue, 16 Jan 2024 16:22:17 +0000
Message-ID: <281247.c1894078009@nixpkgs.nixlore.dev>
In-Reply-To: <281247@nixpkgs.nixlore.dev>
References: <281247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281247#issuecomment-1894078009
X-GitHub-Login: whitfieldts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You still need to change the commit message to `python3Packages.wyoming: 1.4.0 -> 1.4.2` (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).
> 

done.

> It seems that `wyoming-openwakeword` and `wyoming-faster-whisper` are broken because of dependency issues of the library (@mweinelt as you're maintainer of those, if you don't know already :) ), but they're already broken on `master`.

Did I missed running some set of tests?  I saw something in the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) about it, but I wasn't sure what I was looking at and was hoping someone would clue me in if it wasn't an automated process.  (Sorry for being so new ... hopefully I can pay the time back by helping out a bit).
