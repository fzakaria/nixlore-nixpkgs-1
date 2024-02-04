From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Sun, 04 Feb 2024 17:11:20 +0000
Message-ID: <284551.c1925841487@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#issuecomment-1925841487
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There appears to be a problem when trying to build the manual with options of this type:

> ```nix
>     type = lib.types.attrTag {
>       a = lib.types.int;
>     };
> ```

I've changed it to take options instead of types. This showed that `assert` was not good enough. I've added a custom error message for this just now.
