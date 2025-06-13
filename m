From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapwatcher: init at 1.0.1
Date: Fri, 13 Jun 2025 05:05:30 +0000
Message-ID: <404694.c2969050476@nixpkgs.nixlore.dev>
In-Reply-To: <404694@nixpkgs.nixlore.dev>
References: <404694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404694#issuecomment-2969050476
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package may not fit into Nixpkgs, as it only has 1 star and very few commits (https://github.com/OpenIndex/IMAPWatcher/commits/master). You can still package it if it belongs to a bigger project that you are going to package, otherwise [NUR](https://nur.nix-community.org/) or a flake in the repo would be better.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
