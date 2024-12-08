From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: 1.8.2 -> 1.8.3
Date: Sun, 08 Dec 2024 15:32:31 +0000
Message-ID: <363206.c2526182798@nixpkgs.nixlore.dev>
In-Reply-To: <363206@nixpkgs.nixlore.dev>
References: <363206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363206#issuecomment-2526182798
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get these errors on first launch:
> 
> ```
> [FAILURE] JsonValueCtx: Element /geometry/x is missing in options.json, using default value.
> [FAILURE] JsonValueCtx: Element /geometry/y is missing in options.json, using default value.
> ```
> 
> But after that, it functions properly on all subsequent launches. Merging after ofborg eval.

I don't seem to get these failures. Could be due to leftover configs?
