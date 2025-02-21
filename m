From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lzextras: 0.1.19 -> 0.2.1
Date: Fri, 21 Feb 2025 21:57:24 +0000
Message-ID: <383532.c2675629698@nixpkgs.nixlore.dev>
In-Reply-To: <383532@nixpkgs.nixlore.dev>
References: <383532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383532#issuecomment-2675629698
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. lze.h does not exist on the version of lze currently on nixpkgs

https://github.com/NixOS/nixpkgs/pull/383531 <- said new version of lze

The other PR needs to go in first. Then this test will hopefully pull the new version and all will be good.

The tests are relying on lze.h which is in the newer version of lze but not the older one.

If accepting the other PR doesnt fix this test, I will cancel it and try again so that hopefully it will get the updated version then, but this PR is the PR after that one, so once it is accepted, it should go into the history before this PR does, thus fixing the test.
