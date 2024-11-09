From: "Person1873" <Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sat, 09 Nov 2024 12:43:18 +0000
Message-ID: <354700.c2466200470@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#issuecomment-2466200470
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It relies on another package to be built with that patch. This package will build fine as is. However it's partner package dwl needs to be built with the IPC patch. 9 Nov 2024 7:51:13 pm Felix _**@**_.***>:
> 
> ahh now i see, then no idea how that is handled in nix 🙈

Incidentally, there is another package already in the nixpkgs repo's called dwlb which also depends on this patch to work correctly.
