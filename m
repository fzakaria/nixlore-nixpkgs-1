From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 14:21:14 +0000
Message-ID: <425040.c3069798532@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3069798532
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not object to adding a proper channel for package requests **as long as** it does not lead to low-quality package maintenance.

Many people seeing package requests as the reason for low-quality package maintenance, I don't see the strong correlation here. The person raised the request and the person who finds the package interesting and package the package can be very two different person. And whether the person who packaged the package decide to drop or maintain the package at later point I believe already have very little to do with the original package request?

To me, I only see package request as a way to track what's missing in nixpkgs, and to track all possible progress or information such as who may/maynot working on that packing that package already. 

Below is a quote from Ubuntu's packing request guideline for example:

> Because we want Free Software to reach as many people as possible and do not want to have too much duplication of packaging effort, it is useful for packages that meet the requirements of the [Debian Free Software Guidelines](http://www.debian.org/social_contract#guidelines) to be requested within Debian's [Work-Needing and Prospective Packages](http://www.debian.org/devel/wnpp/) (WNPP) process by filing a Request for Package (RFP) bug on the WNPP package in Debian's bugtracker. If you file a needs-packaging bug, please link it to the Debian WNPP bug as well.

Hiding the issue template or discouraging people raise such request is never a good cause to fix the fundamental issue here.
