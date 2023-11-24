From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Fri, 24 Nov 2023 10:53:28 +0000
Message-ID: <269586.rc1404220036@nixpkgs.nixlore.dev>
In-Reply-To: <269586.patch.37b853dc21e0@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev> <269586.patch.37b853dc21e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#discussion_r1404220036
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -278,6 +278,23 @@ rec {
> [...]
> +    instead of throwing the "attribute is missing" error.
> +
> +    Example:
> +      getExistingAttrs [ "a" "b" "d" ] { a = 1; b = 2; c = 3; }
> +      => { a = 1; b = 2; }
> +
> +    Type:
> +      getAttrs :: [String] -> AttrSet -> AttrSet

```suggestion
      getExistingAttrs :: [String] -> AttrSet -> AttrSet
```
