From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sun, 01 Sep 2024 07:27:43 +0000
Message-ID: <338334.c2323209471@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323209471
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked it again as a draft because something is not working currently with scipy and numpy_2 - both dependencies got mixed somehow - headers from numpy_2 were used with shared objects of numpy_1. Should be fixable.
