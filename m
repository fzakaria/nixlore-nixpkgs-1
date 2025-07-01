From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_=E2=80=98dpkg-1.22.19=E2=80=99_is_marked_as_broken,?= =?utf-8?q?_refusing_to_evaluate.?=
Date: Tue, 01 Jul 2025 21:15:07 +0000
Message-ID: <421057.c3025555002@nixpkgs.nixlore.dev>
In-Reply-To: <421057@nixpkgs.nixlore.dev>
References: <421057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421057#issuecomment-3025555002
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```text
>        error: Package ‘dpkg-1.22.20’ in /nix/store/6f34rina5i0vrdd87kflkypnh9wnmc0q-source/pkgs/by-name/dp/dpkg/package.nix:111 is marked as broken, refusing to evaluate.
> ```
> 
> Got a new version of dpkg after update, but the same error message still occurs.

As the error message says, try running it with broken builds allowed, impure mode and then trying to run the binary it produces directly. If this works then we should be able to remove the broken field from this package
