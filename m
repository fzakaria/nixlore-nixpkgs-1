From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox
Date: Fri, 03 May 2024 15:15:09 +0000
Message-ID: <300483.c2093223798@nixpkgs.nixlore.dev>
In-Reply-To: <300483@nixpkgs.nixlore.dev>
References: <300483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300483#issuecomment-2093223798
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be that we use a JDK that doesn't have `wsimport` anymore. See also: https://gitweb.gentoo.org/repo/gentoo.git/tree/app-emulation/virtualbox/virtualbox-7.0.14-r2.ebuild#n85

@Magicloud @MaxSilvesterQWE Can you check whether this PR ( https://github.com/NixOS/nixpkgs/pull/308824 ) fixes things for you? Ideally, if you could run `nixpkgs-review` on that PR, I'd be super grateful!
