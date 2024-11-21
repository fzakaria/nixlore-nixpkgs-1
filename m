From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: incompatible with Go > 1.21, needs update
Date: Thu, 21 Nov 2024 20:40:42 +0000
Message-ID: <351119.c2492281775@nixpkgs.nixlore.dev>
In-Reply-To: <351119@nixpkgs.nixlore.dev>
References: <351119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351119#issuecomment-2492281775
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asmundo glad to hear it's working for y'all!

The reason I selected 7.56.2 is because it's the first minor version that's built with Go 1.22, and I was working under a deadline to get the dcgm integration working so I wanted to minimize the number of breaking changes I would be fixing. I'm not aware of any technical reason not to jump immediately up to at least 7.58.2 (not sure if 7.59.0 will need any patch releases, it's pretty new). In general it can be nice to have more intermediate versions in the nixpkgs history/cache, but I don't think specific version constraints apply too much with `datadog-agent`, AFAIK you generally just want the latest version.

That deadline was today so I'm hoping to find the time to fix up my branch and put up a PR this weekend. If you would like to take a shot at a more recent version on top of my branch please feel free, and I'll include it in that PR! Hopefully there will be a lot fewer changes needed to the derivations.
