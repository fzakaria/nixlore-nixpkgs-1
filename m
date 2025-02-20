From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkhtml: Fix compile error
Date: Thu, 20 Feb 2025 00:54:12 +0000
Message-ID: <383120.c2670118156@nixpkgs.nixlore.dev>
In-Reply-To: <383120@nixpkgs.nixlore.dev>
References: <383120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383120#issuecomment-2670118156
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the project is very dead, out of curiosity do you rely on packages that requires gtkhtml (xiphos?)

Yes. I'm also part of the upstream Xiphos development team.

> 
> Can you also add a short comment above the `./typecast.diff` line mentioning the patch is for fixing GCC 14 build?

Ah. I figured it was a GCC change since it has compiled fine for the past dozen years, but didn't know exactly which version. I'll add a comment to that effect.
