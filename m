From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: do not run check_now test
Date: Fri, 01 Mar 2024 10:33:15 +0000
Message-ID: <292480.c1972937322@nixpkgs.nixlore.dev>
In-Reply-To: <292480@nixpkgs.nixlore.dev>
References: <292480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292480#issuecomment-1972937322
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, sorry. this was caused by me enabling these tests in https://github.com/NixOS/nixpkgs/pull/285623/commits/6c8f89faa9d1dbcae853a218c783fbe06d447507.

when I did the (manual) backport to 23.11 in https://github.com/NixOS/nixpkgs/pull/286145, I didn't include this, for fear of something like this happening.

thanks for taking care of this.
