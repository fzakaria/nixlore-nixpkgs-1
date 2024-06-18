From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains-jdk: 17.0.11 -> 21.0.3
Date: Tue, 18 Jun 2024 14:27:07 +0000
Message-ID: <318036.c2176242929@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036#issuecomment-2176242929
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be the same issue, as `idea-community = if stdenv.isDarwin || stdenv.isAarch64 then idea-community-bin else idea-community-src` (assuming you're on x86_64-linux).

Ah, gotcha, great - indeed I am.
