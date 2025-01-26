From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jax: fix build on Darwin
Date: Sun, 26 Jan 2025 17:10:20 +0000
Message-ID: <376874.c2614510634@nixpkgs.nixlore.dev>
In-Reply-To: <376874@nixpkgs.nixlore.dev>
References: <376874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376874#issuecomment-2614510634
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage thanks for the detailed explanation. In this case, I think all other test cases in the test file are passing (and there are plenty), so probably worth keeping just this test case disabled, for now.

About URL, I will move above to make it more clear. (Though I actually don't know if this is necessarily the same problem in upstream since the error is quite generic.)
