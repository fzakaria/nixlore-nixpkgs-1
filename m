From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add `imapAttrs` and `imapAttrs'`
Date: Mon, 08 Sep 2025 17:19:25 +0000
Message-ID: <270049.rc2330871081@nixpkgs.nixlore.dev>
In-Reply-To: <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
References: <270049@nixpkgs.nixlore.dev> <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270049#discussion_r2330871081
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1639,6 +1639,43 @@ runTests {
> [...]
> +          c = 3;
> +        };
> +    expected = {
> +      a0 = 1;
> +      b1 = 3;
> +      c2 = 5;
> +    };
> +  };

Could need one or two more tests especially for imap0attrs' 
We could try to think about more edge cases. 

- value: throw, should be lazy
- String context should be preserved on the value.
- maybe something else?
