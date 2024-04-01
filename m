From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 01 Apr 2024 18:23:56 +0000
Message-ID: <299409.rc1546676995@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.e1f9b0114eaf@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.e1f9b0114eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1546676995
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix

Not a big fan of the reformat, but now is actually a pretty good time to get one in, you/others care to do so. "Now" being more _before_ than _after_ a release branch-off.

Could you do the reformat in a separate commit and perhaps make it the first one?
