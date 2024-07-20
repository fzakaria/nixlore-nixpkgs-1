From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sat, 20 Jul 2024 17:22:23 +0000
Message-ID: <326677.c2241235412@nixpkgs.nixlore.dev>
In-Reply-To: <326677@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#issuecomment-2241235412
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On that note, I don't think we should introduce this into nixpkgs. We're trying to get rid of dependency on freeimage, not add more. -- @eclairevoyant ([#326677 (comment)](https://github.com/NixOS/nixpkgs/pull/326677#issuecomment-2230081986))
> 
> Would agree, but it seems to be the only option for J2ME gaming which i would like to use on my Nokia N900 so like ideally if we could give it the steam treatment or alike?

I don't know what the "steam treatment" is. Of course this is not wasted work, this package expression can be reused/shared however needed. I'm just speaking about nixpkgs itself as we want to reduce the insecure dependencies - which usually requires upstream cooperation if we want to keep it in nixpkgs. If they don't make the necessary changes, it should eventually be dropped (I've gone ahead with trying to drop one of the packages I maintain for the same reason).
