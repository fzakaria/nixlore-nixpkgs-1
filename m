From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 15 Jan 2025 20:26:50 +0000
Message-ID: <369283.r2553827623@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#pullrequestreview-2553827623
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to see the widely scoped `with` removed and the function documented.

In the event that #234651 lands in the next few days, basing `buildTypstPackage` on top of that seems like a wise move. As I see it, this function is adapting `stdenvNoCC.mkDerivation` to provide a build environment for `typst`.

I haven't taken a look at the changes in this PR other than in `pkgs/build-support`.
