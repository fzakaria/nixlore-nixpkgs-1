From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Thu, 17 Oct 2024 08:32:24 +0000
Message-ID: <348479.c2418905643@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2418905643
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to move it to _Ready for review_, to see if it passes the automatic online build process, since it may just fail on my local system.

Thanks for working on it. Looks like the checks are passing. 
If it still doesn't work on your system which you can check by fetching the binary from CI cache then we can export the DNS specific variables which seems to be working on your system and won't be breaking for others as well. 

One more request, can you please add yourself as maintainer here, at this point, you've really gone deep in order to fix the issue and understand it better than me.
