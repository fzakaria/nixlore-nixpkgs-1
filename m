From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wyoming: 1.4.0 -> 1.4.2
Date: Tue, 16 Jan 2024 14:14:15 +0000
Message-ID: <281247.r1823523927@nixpkgs.nixlore.dev>
In-Reply-To: <281247@nixpkgs.nixlore.dev>
References: <281247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281247#pullrequestreview-1823523927
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You still need to change the commit message to `python3Packages.wyoming: 1.4.0 -> 1.4.2` (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).

It seems that `wyoming-openwakeword` and `wyoming-faster-whisper` are broken because of dependency issues of the library (@mweinelt as you're maintainer of those, if you don't know already :) ), but they're already broken on `master`.
