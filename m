From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinegar: add segrevert patch for wine
Date: Thu, 14 Dec 2023 14:32:15 +0000
Message-ID: <273810.c1855959331@nixpkgs.nixlore.dev>
In-Reply-To: <273810@nixpkgs.nixlore.dev>
References: <273810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273810#issuecomment-1855959331
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @nyabinary while testing your code snippet above, the package we were calling got updated which broke the patching process and now we might have to wait for the vinegar developers to update their patch for it to properly work with the new wine version that was pushed to nixpkgs (or for some reason, my system was only able to get it just now) but in the meantime we can call a previous version of wine from this commit in nixpkgs: https://github.com/NixOS/nixpkgs/archive/5a9c737c587d2c34d63c5b3cb53c6ab0705bdf4f.tar.gz however I'm not sure so how to do this so this PR might be on holdout until I or someone else figures out how to go about doing this.
> 
> That is heavily frowned upon/discouraged pinning stuff to older versions of packages, I'm pretty sure.

Yes, that is why I'm not attempting it but left the workaround for anyone that wants to attempt it locally on their systems.
