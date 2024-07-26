From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rudimentary support of VPP
Date: Fri, 26 Jul 2024 15:10:19 +0000
Message-ID: <290529.c2252968773@nixpkgs.nixlore.dev>
In-Reply-To: <290529@nixpkgs.nixlore.dev>
References: <290529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290529#issuecomment-2252968773
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see #256601 mentioned anywhere here, which is a PR for the same package/module which seems to have stalled. It seems there is a small number of people who still do want to see this land, at the very least the package (leaving potential users to write their own opinionated service until an unopinionated one hits in upstream). So considering that this PR here is the one that has seen the more recent update and is ahead in the version, would it be possible to get the package part of this factored out (in an up-to-date version if possible) into a separate PR so that at least users have a package to work with until a module (and corresponding tests) hit? As the latter seem to be the parts that attract more review, the package would probably get merged earlier and allow people to get started in the mean time.
