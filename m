From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Fri, 30 Aug 2024 07:30:51 +0000
Message-ID: <331384.rc1738109488@nixpkgs.nixlore.dev>
In-Reply-To: <331384.rc1730121564@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.rc1730121564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1738109488
X-GitHub-Login: ibizaman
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

Indeed, I added a test for that.
