From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cbor: fix homepage
Date: Tue, 23 Apr 2024 14:48:33 +0000
Message-ID: <306280.rc1576397784@nixpkgs.nixlore.dev>
In-Reply-To: <306280.rc1576236604@nixpkgs.nixlore.dev>
References: <306280@nixpkgs.nixlore.dev> <306280.rc1576236604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306280#discussion_r1576397784
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cbor/default.nix b/pkgs/development/python-modules/cbor/default.nix
> @@ -1,23 +0,0 @@
> [...]
> -  };
> -
> -  # Tests are excluded from PyPI and four unit tests are also broken:
> -  # https://github.com/brianolson/cbor_py/issues/6
> -  doCheck = false;
> -
> -  meta = with lib; {
> -    homepage = "https://bitbucket.org/bodhisnarkva/cbor";

That's okay. I'm also confused :)

Would you mind creating another PR updating the homepage? However, the dead link is still marked as the homepage [on PyPI](https://pypi.org/project/cbor/).

Unfortunately, the library seems dead to me.
