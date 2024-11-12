From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.weasyprint: 62.3 -> 63.0
Date: Tue, 12 Nov 2024 17:35:43 +0000
Message-ID: <355224.rc1838517405@nixpkgs.nixlore.dev>
In-Reply-To: <355224@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224#discussion_r1838517405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
> @@ -2,40 +2,26 @@
> [...]
> -    rev = "bda62b101530588718d931d61bcc343a628b9af9";
> -    # for tests
> -    fetchSubmodules = true;
> -    hash = "sha256-Exjxdm0VnnjHUKjquXsC/zDmwA7bELHdX1f55IGBjYk=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-EMCXL2/A++6Hw+23ZUk1dBXpRUjBrhDrzN6hb7QEqbc=";
>    };

Fetching from github is usually preferred because most packages don't ship tests and also if uploads are done manually, they forget things from time to time.
