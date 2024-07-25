From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Thu, 25 Jul 2024 13:34:50 +0000
Message-ID: <315411.rc1691455690@nixpkgs.nixlore.dev>
In-Reply-To: <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1691455690
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -157,6 +157,76 @@ rec {
> [...]
> +
> +    Example:
> +      trim' { start = true; } "   hello, world!   "}
> +      => "hello, world!   "
> +      trim' { end = true; } "   hello, world!   "}
> +      => "   hello, world!"
> +  */
> +  trim' =

```suggestion
  trimWith =
```

This is emerging as a convention when an attribute set is the first argument used to configure the function :)
