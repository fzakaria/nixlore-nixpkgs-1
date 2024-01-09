From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gocode: remove
Date: Tue, 09 Jan 2024 21:22:44 +0000
Message-ID: <279217.c1883816305@nixpkgs.nixlore.dev>
In-Reply-To: <279217@nixpkgs.nixlore.dev>
References: <279217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279217#issuecomment-1883816305
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like staging had unrelated breakage.

`       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "filemagic" at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/development/python-modules/jira/default.nix:5`

Could you rebase and if it evals will merge
