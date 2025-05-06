From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] doas-keepenv: init at 1.0
Date: Tue, 06 May 2025 18:21:06 +0000
Message-ID: <404690.r2819199673@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690#pullrequestreview-2819199673
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Needs some changes. Also:

I would recommend to consult https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

Mainly:

> Before adding a new package, please consider the following questions:
> 
> * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
> * Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.
> * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
> * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
>   * In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.

This is a package authored by you, just released a couple days ago, and shows no signs of anyone else using it. I am not sure this is appropriate for nixpkgs use at the moment. Including a flake or package file in your repo would be good for gauging interest though.
