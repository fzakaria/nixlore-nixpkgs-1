From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.highdicom: init at 0.22.0
Date: Sat, 10 Feb 2024 15:28:56 +0000
Message-ID: <277954.c1937044097@nixpkgs.nixlore.dev>
In-Reply-To: <277954@nixpkgs.nixlore.dev>
References: <277954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277954#issuecomment-1937044097
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this PR landed, I'm getting this error:

> error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "setuptools_scm" at /home/intj/.cache/nixpkgs-review/pr-287792-3/nixpkgs/pkgs/development/python-modules/pillow-jpls/default.nix:20, did you mean "setuptools-scm"?'

Now fixed by #287802
