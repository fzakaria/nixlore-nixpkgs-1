From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 13 Mar 2024 12:31:07 +0000
Message-ID: <293722.c1994282319@nixpkgs.nixlore.dev>
In-Reply-To: <293722@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#issuecomment-1994282319
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol @afh I just have a question if that is ok. I can see the package has now been added to the Nixpkgs repo under the unstable section, but this fails to install for me when using the suggested methods such as `nix-shell -p clipse` or adding the package to my configuration.nix file. The errors suggest clipse is undefined/not found. Is this expected while on the unstable/master branch or do I need to backport this PR to the release branch in order to resolve? I have read through the docs but still a bit unsure. Thanks!
