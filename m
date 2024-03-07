From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.16.0 -> 0.16.4
Date: Thu, 07 Mar 2024 15:43:58 +0000
Message-ID: <293898.c1983796838@nixpkgs.nixlore.dev>
In-Reply-To: <293898@nixpkgs.nixlore.dev>
References: <293898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293898#issuecomment-1983796838
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not force-push https://github.com/NixOS/nixpkgs/pull/286848 instead?

Not a bad idea, but tricky to get right: If work starts on a branch, and then we auto force push work could be lost. For instance, commits following your suggestions in https://github.com/NixOS/nixpkgs/pull/286848 would've been lost. 

Currently nixpkgs-upkeep hashes based on the new version number and package metadata, which works mostly ok. I'm open to improvements on the deduplication/update logic, just have to ensure that they are non-destructive.
