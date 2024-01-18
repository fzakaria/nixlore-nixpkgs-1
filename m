From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd
Date: Thu, 18 Jan 2024 05:55:54 +0000
Message-ID: <280306.c1897849640@nixpkgs.nixlore.dev>
In-Reply-To: <280306@nixpkgs.nixlore.dev>
References: <280306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280306#issuecomment-1897849640
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's also worth noting that on my (old) MBP, the camera seems to work fine without the facetimehd driver — YMMV, and I'm not 100% certain whether the quality is worse with the built-in driver.

I will give it a try; regardless, something probably still has to be done regarding this module, either marking it as broken/deprecating it or finding a way to fix it somehow, since it is breaking builds.
