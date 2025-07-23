From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Wed, 23 Jul 2025 22:40:15 +0000
Message-ID: <420955.c3110768814@nixpkgs.nixlore.dev>
In-Reply-To: <420955@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#issuecomment-3110768814
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I agree with @ethancedwards8, if you take a look here:
https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

> Before adding a new package, please consider the following questions:
> 
> * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

This is a package that was made 1 month ago. I would not call it mature.

> * Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.

It does have a clear license.

> *  How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

It is unclear how realistic it is that this tool will be used. So far based upon the stars and crates.io usuage, there are not many users beyond the author. Crates.io downloads has a baseline minimum due to bot scraping it.

> * Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.

It seem maintained so far, but is also only a month old.

> * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
> * In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.

Since you are the author, I would guess that you are willing to keep it maintained.
