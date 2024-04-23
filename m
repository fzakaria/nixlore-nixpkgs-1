From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cbor: fix homepage
Date: Tue, 23 Apr 2024 13:12:02 +0000
Message-ID: <306280.rc1576236604@nixpkgs.nixlore.dev>
In-Reply-To: <306280.patch.e87283c9250d@nixpkgs.nixlore.dev>
References: <306280@nixpkgs.nixlore.dev> <306280.patch.e87283c9250d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306280#discussion_r1576236604
X-GitHub-Login: Mic92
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

Ok. I was confused. But the current homepage is actually: https://github.com/brianolson/cbor_py/
