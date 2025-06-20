From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.36-17736-c86a25079 -> 0.0.37
Date: Fri, 20 Jun 2025 09:31:00 +0000
Message-ID: <417625.c2990479842@nixpkgs.nixlore.dev>
In-Reply-To: <417625@nixpkgs.nixlore.dev>
References: <417625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417625#issuecomment-2990479842
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version could possibly be found some "About RPCS3" window and used for reporting game compatibility upstream. I think it makes more sense to record the revision in `postFetch` in `src` with `leaveDotGit=true`. Examples in nixpkgs are plentiful.

This would make sense if we were building latest commits but currently it is redundant with the proper version since we only build point releases. FWIW the [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=rpcs3#n179) also doesn't include the commit hash.
