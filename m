From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix_workspace
Date: Fri, 18 Oct 2024 10:17:02 +0000
Message-ID: <348868.c2422090915@nixpkgs.nixlore.dev>
In-Reply-To: <348868@nixpkgs.nixlore.dev>
References: <348868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348868#issuecomment-2422090915
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `-DBUILD_SHARED_LIBS=ON` to `libogg`'s `cmakeFlags` fixes things (by making the `.so` libs build again.
> 
> This should probably be fixed in `libogg` - do you agree @ehmry?

Yes I agree. Sorry about this regression.
