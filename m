From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rakudo: 2025.03 -> 2025.04
Date: Wed, 14 May 2025 16:36:19 +0000
Message-ID: <406978.r2840847930@nixpkgs.nixlore.dev>
In-Reply-To: <406978@nixpkgs.nixlore.dev>
References: <406978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406978#pullrequestreview-2840847930
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, and thank you for wanting to maintain rakudo ❤️ 

There appears to be an unrelated eval failure in master right now, but have built from the PR branch and tested fine.

```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "SDL2_classic_mixer_2_0" at /Users/sgo/.cache/nixpkgs-review/pr-406978-1/nixpkgs/pkgs/development/python-modules/pygame-ce/default.nix:23'
```

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
