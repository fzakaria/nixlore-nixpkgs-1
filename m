From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Sun, 27 Apr 2025 17:45:04 +0000
Message-ID: <402220.c2833566159@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#issuecomment-2833566159
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit concerned with how... young this package is. It's never a good sign when upstream doesn't include an install script and makes such a large number of assumptions about the underlying environment.
> 
> Are you sure that packaging and maintaining this is worth it? No other distro has packaged it officially, and I'm not sure how many people will actually use this.

Upstream should have a setup script to make this easier to maintain. I was referring to the AUR for what dependencies are needed, and some were missing to have it function. Even with a setup script, there is likely a need for patches because this is non-FHS. The same goes for another gaming application called GOverlay that I started to maintain.

I just stumbled upon Faugus Launcher yesterday looking for other projects like Lutris and I wanted to try it out. It just so happened that the OpenSUSE maintainer, @ToRRent1812, was requesting the package recently and the original request from last year has quite a few thumbs ups. So there is at least some demand for this package.
