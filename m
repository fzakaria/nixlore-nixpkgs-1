From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Fri, 08 Dec 2023 08:11:21 +0000
Message-ID: <270558.c1846738563@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1846738563
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that these \*24k builds are all *tiny*; usually just one or two files to be compiled each.

On my dog slow 2.2GHz 10W Celeron J4105, the randomly chosen `emacs.pkgs.smalltalk-mode` takes 10s (including eval) and a few other random packages I tried were in the same ballpark. 

`emacs.pkgs.magit` and `emacs.pkgs.helm` are about the largest emacs packages I can think of and these two only take 1-2m to build. On my dog slow Celeron mind you.

A bit of back of the napkin math tells me that this extremely slow machine by itself would take about half a day to build all emacsPackages for its platform. I highly doubt this could block hydra for anything more than a few hours.
