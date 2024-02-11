From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm-16.0.6
Date: Sun, 11 Feb 2024 19:42:02 +0000
Message-ID: <284056.c1937849271@nixpkgs.nixlore.dev>
In-Reply-To: <284056@nixpkgs.nixlore.dev>
References: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056#issuecomment-1937849271
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad we have this record of what's going on for the next person who runs into this.  It's not clear to me what the right packaging answer is.  I agree that upstream in llvm would be better than in nixpkgs, since I assume the problem is not unique to nixpkgs.
