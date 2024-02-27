From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: remove darwin support
Date: Tue, 27 Feb 2024 21:21:51 +0000
Message-ID: <289780.c1967612352@nixpkgs.nixlore.dev>
In-Reply-To: <289780@nixpkgs.nixlore.dev>
References: <289780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289780#issuecomment-1967612352
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this patch patches the autotools but `autoreconfHook` is not used to rebuild the configure scripts so it seems to effectively do nothing.
> 
> the configure flags should be deleted.
> 
> darwin doesn't build.

I will put platforms only to Linux
