From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sat, 24 Aug 2024 20:08:07 +0000
Message-ID: <331384.rc1730121564@nixpkgs.nixlore.dev>
In-Reply-To: <331384.patch.9e92dbb5f0da@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.patch.9e92dbb5f0da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730121564
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -2461,4 +2464,109 @@ runTests {
> [...]
> +          b = [ "nestedList" 1 "b" ];
> +          c = [ [ "nestedList" 1 "c" 0 ] [ "nestedList" 1 "c" 1 ] ];
> +          d = [ { a = [ "nestedList" 1 "d" 0 "a" ]; } ];
> +          e = { a = [ "nestedList" 1 "e" "a" ]; };
> +        }
> +      ];
> +    };
> +  };

The `false` condition is not covered. Please add test cases where the predicate returns both booleans in a way that shows the intended behavior.
