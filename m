From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Wed, 17 Apr 2024 07:56:03 +0000
Message-ID: <298680.rc1568393975@nixpkgs.nixlore.dev>
In-Reply-To: <298680.rc1568388863@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.rc1568388863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1568393975
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1468,13 +1466,10 @@ runTests {
>      expected  = "«foo»";
>    };
>  
> -  testToPlist =
> -    let
> -      deriv = derivation { name = "test"; builder = "/bin/sh"; system = "aarch64-linux"; };

@Mindavi that was suggested [here](https://github.com/NixOS/nixpkgs/pull/298680#pullrequestreview-1958799006). It's removing an unused binding in this case, which was highlighted by the linter.
