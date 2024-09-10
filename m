From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrift-ls: change binary name to mimic upstream
Date: Tue, 10 Sep 2024 12:22:44 +0000
Message-ID: <340976.c2340560144@nixpkgs.nixlore.dev>
In-Reply-To: <340976@nixpkgs.nixlore.dev>
References: <340976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340976#issuecomment-2340560144
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I formatted the file with nixfmt because i've had PR checks fail in the past 😅

The CI ignores files which aren't compliant with RFC 166 style in the PR's base commit to start with, so you should never *need to* reformat a file which wasn't already in that style.

It's of course fine to reformat files for your own drvs etc. but reformating large files (like the maintainers' list or `top-level/*.nix`) in an otherwise-unrelated PR makes review harder and merge conflicts likelier, that's why I requested not doing it in this case.
