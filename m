From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support libtheora
Date: Fri, 09 Feb 2024 22:29:13 +0000
Message-ID: <287300.c1936687860@nixpkgs.nixlore.dev>
In-Reply-To: <287300@nixpkgs.nixlore.dev>
References: <287300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287300#issuecomment-1936687860
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin 
> Please explain why it's needed and if the fix can be upstreamed in either the commit msg or a comment

**Why its needed**
1. Mentioned in the commit message "Part of a larger effort to add mingw support for qtmultimedia"
2. A patch was added so there wasn't a link error. EXPORT doesn't seem to be understood by the linker used in stdenv
3. See linked issue https://github.com/NixOS/nixpkgs/issues/274274

**Can it be upstreamed?**
Yes. Originally got all the overlays working against 23.11. See https://github.com/seanybaggins/qt-package-overalys/tree/bcd044bdba9be492e4694d096edb0bb4e9dbb027
