From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ntopng
Date: Tue, 11 Feb 2025 10:03:14 +0000
Message-ID: <380866.c2650329378@nixpkgs.nixlore.dev>
In-Reply-To: <380866@nixpkgs.nixlore.dev>
References: <380866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380866#issuecomment-2650329378
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I don't want to run unstable and non released versions on my router, so I'm just using an overlay of nixpkgs at rev b71d04bcc6b5a5526ed493e1c8dda89c9d381e7f, which has a working ntopng 6.2.

I think we should revert the ndpi 4.11 -> 4.12 commit, rather than "fail forward" and update ntopng to a non-released version.
