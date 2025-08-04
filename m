From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.astropy-helpers: cannot be installed
Date: Mon, 04 Aug 2025 09:39:56 +0000
Message-ID: <424288.c3149840237@nixpkgs.nixlore.dev>
In-Reply-To: <424288@nixpkgs.nixlore.dev>
References: <424288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424288#issuecomment-3149840237
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report and for the patch. The `astropy-helper` package is deprecated, and it is no longer used in  Astropy coordinated or infrastructure packages. Why does it need to be ported to Python 3.13 ?

Source: https://astropy-helpers.readthedocs.io/en/stable/
