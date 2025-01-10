From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Fri, 10 Jan 2025 17:29:56 +0000
Message-ID: <335110.c2583318834@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2583318834
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
>     args+=" ${pytestFlagsArray[@]}"
> ```
> 
> That’s not quite…
> 
> Eh, whatever.

We introduced `pytestFlags` in #347194.

`pytestFlagsArray` is still around, but we can now start migrating away from it - to eventually get rid of it.

(same for unittestFlags[Array])
