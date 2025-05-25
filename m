From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 25 May 2025 20:53:07 +0000
Message-ID: <410837.c2908074456@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-2908074456
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pylddwrap` is basically a fine package in my opinion, it is a wrapper for `ldd` and it is used by `nix-alien` (and this is why I am the maintainer).
> 
> Right, dropping it is then out of the question - `nix-alien` does have users.
> But you might want to reconsider your library usage. Either fixing the dependencies you require, or moving to something more maintained and less problematic.
> 

What is exactly problematic about it though? Yes, it doesn't get updates but it also rarely breaks and it is not like the library needs new features or bug fixes.
