From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-gcc-version: 12 -> 13 if stdenv.isAarch64
Date: Thu, 07 Dec 2023 23:06:25 +0000
Message-ID: <272674.c1846242641@nixpkgs.nixlore.dev>
In-Reply-To: <272674@nixpkgs.nixlore.dev>
References: <272674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272674#issuecomment-1846242641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://gcc.gnu.org/bugzilla/show_bug.cgi?id=110280 (fixed in GCC 13.2.1, 14.0)

Looks like GCC 13.2.1 isn't released yet? https://gcc.gnu.org/gcc-13/

If you know which commit fixed it we could cherry-pick that.
