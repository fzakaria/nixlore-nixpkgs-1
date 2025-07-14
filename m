From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 14:39:51 +0000
Message-ID: <425040.c3069861068@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3069861068
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And whether the person who packaged the package decide to drop or maintain the package at later point I believe already have very little to do with the original package request?

So you will be happy if we just add a package then drop it like https://github.com/NixOS/nixpkgs/pull/407279 and https://github.com/NixOS/nixpkgs/pull/424485?  This isn't really meaningful if the sole purpose is to close the package request.

I agree with @emilazy that the core issue is not the template but the implied maintenance responsibility put on whoever did the packaging work.  We contributors only have limited capacity and maintaining a package we don't use or know ourselves will only cause burden.

Please bear in mind that most contributors are doing voluntary, unpaid work.  As a Summer of Nix participant, I have no opposition in package requests for NGI projects because I get paid for that.
