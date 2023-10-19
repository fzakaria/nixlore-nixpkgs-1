From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Thu, 19 Oct 2023 21:52:18 +0000
Message-ID: <261848.rc1366177335@nixpkgs.nixlore.dev>
In-Reply-To: <261848.patch.2099ebdf593d@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.patch.2099ebdf593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1366177335
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -50,4 +50,33 @@ rec {
> [...]
> +       stderr>   "bearssl"
> +       stderr> ], but is: [
> +       stderr>   "libressl"
> +       stderr>   "bearssl"
> +       stderr> ]
> +
> +     Type:
> +       assertOneOf :: String -> ComparableVal -> List ComparableVal -> Bool

```suggestion
       assertEachOneOf :: String -> ComparableVal -> List ComparableVal -> Bool
```

And here too I guess...
