From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2
Date: Sat, 10 Feb 2024 15:24:06 +0000
Message-ID: <287792.c1937043110@nixpkgs.nixlore.dev>
In-Reply-To: <287792@nixpkgs.nixlore.dev>
References: <287792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287792#issuecomment-1937043110
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My nixpkgs-review is throwing a seemingly unrelated error, will dig into this one later today.

I suppose it is:

> error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "setuptools_scm" at /home/intj/.cache/nixpkgs-review/pr-287792-3/nixpkgs/pkgs/development/python-modules/pillow-jpls/default.nix:20, did you mean "setuptools-scm"?'

Now fixed by #287802

Just rebased. Try again. I expect it to go well now.
