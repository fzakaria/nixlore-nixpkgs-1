From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Wed, 17 Apr 2024 07:52:15 +0000
Message-ID: <298680.rc1568388863@nixpkgs.nixlore.dev>
In-Reply-To: <298680.patch.7b687a59cd8e@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.patch.7b687a59cd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1568388863
X-GitHub-Login: Mindavi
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

Not sure what the changes in this commit are supposed to do. And apply lints doesn't really seem like a fitting name to me.
