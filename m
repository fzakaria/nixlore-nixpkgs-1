From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Wed, 06 Aug 2025 10:27:00 +0000
Message-ID: <423747.c3159281354@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747#issuecomment-3159281354
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac Thanks for your review and comments.

I'm going to rebase it and remove the merge commit.

> `__darwinAllowLocalNetworking = true;`

I didn't know this! Thanks.
But, it seems to be already used in this package. Is there something missing?
https://github.com/rinx/nixpkgs/blob/cae8eaec49030dc346ea383c1ca0aee3aafbf917/pkgs/by-name/op/open-policy-agent/package.nix#L116-L117
