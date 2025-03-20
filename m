From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix FreeBSD native stdenv again
Date: Thu, 20 Mar 2025 16:10:06 +0000
Message-ID: <389733.c2740984521@nixpkgs.nixlore.dev>
In-Reply-To: <389733@nixpkgs.nixlore.dev>
References: <389733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389733#issuecomment-2740984521
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on my FreeBSD 14.2 VM, I'm still getting a test failure in diffutils (`FAIL: test-time`) when trying to build stdenv. I should be using a fairly recent version of our patched lix with sandboxing.
