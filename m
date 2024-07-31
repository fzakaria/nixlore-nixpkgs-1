From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 20:06:58 +0000
Message-ID: <330747.c2261354710@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261354710
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running
```
GITHUB_TOKEN=<redacted> nix run nixpkgs#nixpkgs-review -- pr 330747 --post-results
```
now

EDIT: Looks like you ran it too, but I'll let mine run aswell, to see if it the workflow works ;)
EDIT2: Looks like `--post-results` is not available anymore?
```
/nix/store/c5ym3hahib1jj9da18niib26a1ly68f7-nixpkgs-review-2.10.5/bin/nixpkgs-review: error: unrecognized arguments: --post-results
```
