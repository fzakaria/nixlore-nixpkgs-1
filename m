From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] R: 4.4.3 -> 4.5.0
Date: Fri, 23 May 2025 07:55:09 +0000
Message-ID: <399350.c2903596816@nixpkgs.nixlore.dev>
In-Reply-To: <399350@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350#issuecomment-2903596816
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jbedo Is it ready for merge?
> 
> For the next pull requests in the future, please avoid creating branches on `NixOS/nixpkgs`, use your own fork instead.

Almost, the sage issues are now fixed but best to wait for hydra to run through. This branch was not created for this PR specifically, it's protected and we always stage the R updates here. The hydra jobset (https://hydra.nixos.org/jobset/nixpkgs/r-updates) points here and is an important part of our update process, though admittedly it has been disabled for a while now..
