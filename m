From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken egg updates
Date: Mon, 16 Sep 2024 21:36:33 +0000
Message-ID: <342360.c2354070976@nixpkgs.nixlore.dev>
In-Reply-To: <342360@nixpkgs.nixlore.dev>
References: <342360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342360#issuecomment-2354070976
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure how to rename earlier ones.

Do you mean you're not sure what to rename it to, or you're not sure how to actually do the rename in git?

> I basically created an .envrc with the packages chicken and chickenPackages_5.chickenEggs.coops-utils, and enabled installation of "broken" packages. This is the output:

In case it's helpful to anyone, this seems to do it: `NIXPKGS_ALLOW_BROKEN=1 nix shell -f. chicken chickenPackages.chickenEggs.coops-utils`
