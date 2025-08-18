From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 13:17:49 +0000
Message-ID: <425040.c3196826073@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196826073
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But keeping the template but adding the disclaimer maintains the entry point for users requesting a package. If that's gone and the only way to even express intent is by opening a pull request or checking another platform (Discourse) then unfamiliar users will be stuck. 

What I can imagine happening is users will create a bunch of blank issues, not familiar with the new pull request workflow nor the requirement to post on discourse and then they'll get quickly shut down and their issue closed because that's not how things are done anymore. And because the package request starts with a PR, there cant even be a *discussion* about the best person to maintain it (like a potential independent contributor vs the upstream devs) or even the best way to package it, whether it be in nixpkgs, the NUR or flakes. 

The template and disclaimer would provide the initial entry point and guidance for each package request, while corralling all the package requests into easily searchable issues with tags. And again, the disclaimer would set the expectations for users as to if a package will ever be added and what it would take to make it happen. And since the issue would be closed automatically after 30 days, again it prevents drive-by packaging just to close issues and neaten up the list.
