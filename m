From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymc: 5.10.3 -> 5.10.4
Date: Mon, 19 Feb 2024 17:20:33 +0000
Message-ID: <288766.r1888918049@nixpkgs.nixlore.dev>
In-Reply-To: <288766@nixpkgs.nixlore.dev>
References: <288766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288766#pullrequestreview-1888918049
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specified: sha256-bOrWgZaSOXXalw251cm5JUDkAARGaxmUk+z3SY6Git8=
           got:    sha256-tiOXbryY2TmeBVrG5cIMeDJ4alolBQ5LosdfH3tpVOA=

That's because the lines https://github.com/pymc-devs/pymc/blob/v5.10.4/pymc/_version.py#L41-L43 are replaced by GitHub when the tarball is downloaded.
This is how we deal with something similar in pikepdf:
https://github.com/NixOS/nixpkgs/blob/5199001f7c631353399098ffd59a07bcaa77f3b9/pkgs/development/python-modules/pikepdf/default.nix#L36-L41
