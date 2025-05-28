From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Wed, 28 May 2025 17:51:37 +0000
Message-ID: <411803.c2917149750@nixpkgs.nixlore.dev>
In-Reply-To: <411803@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#issuecomment-2917149750
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the problem with the version number is actually an upstream bug

I am not sure that it is. I ran the v2.3.0 deb that upstream publishes and the version showed correctly. I assume they inject the correct version when building, like I attempted here, but I did not find how they do that.
