From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add programs.chromium.package back?
Date: Fri, 27 Sep 2024 06:29:16 +0000
Message-ID: <344311.c2378498194@nixpkgs.nixlore.dev>
In-Reply-To: <344311@nixpkgs.nixlore.dev>
References: <344311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344311#issuecomment-2378498194
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things, I think that this issue is worthy of being kept up so when it comes time to re-add programs.chromium.package someone will remember or be inclined to work towards it, however, I think that some things need to be considered and maybe a sightly diffrent implimentation is needed:

-Should this be the same for programs.firefox? 
-Fix the documentation to mention this:
https://search.nixos.org/options?channel=24.05&show=programs.chromium.extensions&from=0&size=50&sort=relevance&type=packages&query=programs.chromium
-And more importantly, to re-impliment packages, by default what you set in programs.chromium should apply to all chromium based browsers, I agree with this, **however I think that you should be able to specify what browser you want to limit installing x extentions too**, so again, by default it will apply to all browsers unless you specify the browser with programs.chromium.packages, then something like this should be made for firefox, and maybe rename the packages thing so people know its being limited to these browsers, I think people will find it useful
