From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Thu, 08 May 2025 11:15:46 +0000
Message-ID: <405187.rc2079515168@nixpkgs.nixlore.dev>
In-Reply-To: <405187.rc2079502170@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.rc2079502170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2079515168
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,28 @@ Before adding a new package, please consider the following questions:
>  
>  * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
>  * Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.
> -* How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
> +* How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.
> +* Is the software maintained upstream? Especially security-critical components should see regular maintenance.

Good point, but this wording is a bit clunky... I'll try to catch your idea, but i probably won't take this 1:1
