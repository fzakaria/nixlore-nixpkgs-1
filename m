From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 18:30:00 +0000
Message-ID: <337274.c2308951263@nixpkgs.nixlore.dev>
In-Reply-To: <337274@nixpkgs.nixlore.dev>
References: <337274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337274#issuecomment-2308951263
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH I'm unsure if such insignificant changes should be included when they force many hours of builds. If everything would default to CA derivations it would be a different story, but that is not the case yet.
> 
> @RCoeurjoly is it ok if we wait for the next version bump for this?

Yes, why not.

Are CA derivations going to be the default any time soon?

Maybe these type of changes would be best in a single PR for all packages, to save on CI resources?
