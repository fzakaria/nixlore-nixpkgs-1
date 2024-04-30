From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.tlcontrib: init
Date: Tue, 30 Apr 2024 07:37:37 +0000
Message-ID: <300695.c2084600918@nixpkgs.nixlore.dev>
In-Reply-To: <300695@nixpkgs.nixlore.dev>
References: <300695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300695#issuecomment-2084600918
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After all this work on texlivePackages, there is still no way to have this as an overlay?

If you mean something like `.overrideScope` , no, `texlivePackages` is still a disappointingly flat attribute set. I have yet to figure out a sensible way to make binaries and TeX Live packages coexist in the same scope.
