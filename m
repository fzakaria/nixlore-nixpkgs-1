From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 12 May 2025 15:20:36 +0000
Message-ID: <406306.c2872999744@nixpkgs.nixlore.dev>
In-Reply-To: <406306@nixpkgs.nixlore.dev>
References: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306#issuecomment-2872999744
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR for your review (no-eval change and tests pass, so should be very easy):

* https://github.com/NixOS/nixpkgs/pull/406483

@benaryorg If the patch you're testing passes tests, might be valuable to comment that upstream. But i think for nixpkgs the arrow-cpp 19 revival is safest.
