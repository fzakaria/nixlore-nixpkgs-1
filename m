From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 12:28:09 +0000
Message-ID: <425040.c3196510375@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196510375
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could even add a bunch of links to documentations to guide new contributors on how to create and maintain a package, or even recommend that they create their own flake for maintaining it. The latter, having separate flakes, would also help to reduce the resource requirements for keeping the package in nixpkgs itself. 

As a community, I think we should be moving more towards flakes and other independent packaging solutions, preferably maintained by the upstream developers themselves. This would help delegate the effort of maintaining packages and help make nixpkgs leaner, faster and better maintained.
