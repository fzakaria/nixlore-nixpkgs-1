From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Thu, 10 Apr 2025 00:26:59 +0000
Message-ID: <397240.c2791254433@nixpkgs.nixlore.dev>
In-Reply-To: <397240@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#issuecomment-2791254433
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 2 packages failed to build
> 
> I assume that's because of something that's broken on staging? My branch is based on master and there matplotlib builds just fine with these changes.

Yes, it's a local failure. Something ate all the space on `/build`.
