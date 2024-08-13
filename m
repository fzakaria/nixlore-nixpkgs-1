From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix merging of functions
Date: Tue, 13 Aug 2024 09:37:21 +0000
Message-ID: <334120.c2285813316@nixpkgs.nixlore.dev>
In-Reply-To: <334120@nixpkgs.nixlore.dev>
References: <334120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334120#issuecomment-2285813316
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mergeDefaultOption` is used in `types.unspecified` and other types that don't have an explicit merge function.

Could you give an example of a module where the error occurs?

(We'll need this for a test case anyway; see `lib/tests/modules.sh` and `lib/tests/modules` for its data, though I haven't determined whether this is a non-breaking solution yet - can be tricky)
