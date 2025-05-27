From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Tue, 27 May 2025 09:53:07 +0000
Message-ID: <402079.c2911905581@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2911905581
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Moving to 25.05 fixes this for good, I would also recommend that, especially now that 25.05 is the new stable.
> 
> Is it backported to 25.05 and unstable?

It's the other way around, the fix has landed long ago in unstable (which has since branched off into 25.05) and have not yet been backported to 24.11.
