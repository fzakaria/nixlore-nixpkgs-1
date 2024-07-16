From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gettext: 0.21.1 -> 0.22.4
Date: Tue, 16 Jul 2024 11:56:14 +0000
Message-ID: <279197.c2230706688@nixpkgs.nixlore.dev>
In-Reply-To: <279197@nixpkgs.nixlore.dev>
References: <279197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279197#issuecomment-2230706688
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a few changes I was planning to submit as cleanup for Darwin but haven’t had an opportunity to do so yet. If you’d like to include them, see below. Otherwise, I can cherry-pick them into a separate PR. (May require some modification since my branch was using https://github.com/NixOS/nixpkgs/pull/299647 as a base.)

* https://github.com/reckenrode/nixpkgs/commit/7698dfe7bd27cc1caddbd44f8b19933461ddabb3 - fixes building FontForge with gettext 0.22;
* https://github.com/reckenrode/nixpkgs/commit/71b04150a0d71a7b008cb02f8b2c7640cd7676f2 - propagating frameworks from the stdenv breaks `overrideSDK`; and
* https://github.com/reckenrode/nixpkgs/commit/ecd4aa5193c9119415ceb63d6375cc2567916e9e - clang 18 compatibility.

These may or may not be necessary. I need to retest.
* https://github.com/reckenrode/nixpkgs/commit/206842a1e33f0b15e47d41ad73bb34774c287584 - add a separate `dev` output (also needed for Darwin’s bootstrap); and
* https://github.com/reckenrode/nixpkgs/commit/3506856ee316d9967e9f466fe42a74b5d6c50893 - only use `out` on Darwin.
