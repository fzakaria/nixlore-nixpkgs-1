From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: explicitly build with golang 1.22
Date: Fri, 18 Oct 2024 10:26:28 +0000
Message-ID: <348416.c2422127001@nixpkgs.nixlore.dev>
In-Reply-To: <348416@nixpkgs.nixlore.dev>
References: <348416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348416#issuecomment-2422127001
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talking about this on Matrix it seems like the consensus is to NOT override the compiler version, as this litters Nixpkgs with lots of disparate compiler versions, which are then really hard to remove.

Recommended course of action is instead to try to patch the software to work with the currently supported compiler, if at all possible, and only then override the version.

So considering we've found a better fix for this already in https://github.com/NixOS/nixpkgs/pull/348762, I suggest we close.
