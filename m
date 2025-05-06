From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 06 May 2025 13:32:46 +0000
Message-ID: <402815.c2854600145@nixpkgs.nixlore.dev>
In-Reply-To: <402815@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815#issuecomment-2854600145
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oof, I don't super like this. Maybe we need a separate build and wrap kind of thing.
> 
> I thought we already have that. Yeah, we definitely need that to avoid rebuilding kdendlive uselessly.

@K900 @SuperSandro2000  It sounds like putting aside the issue of how configurable this needs to be, creating the actual wrapper in another derivation would be the right fix for this issue, right?

I'll see if I find a good example of someone doing that.
