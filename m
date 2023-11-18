From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geomet: 1.0.0 -> 1.1.0
Date: Sat, 18 Nov 2023 23:28:13 +0000
Message-ID: <268290.r1738497896@nixpkgs.nixlore.dev>
In-Reply-To: <268290@nixpkgs.nixlore.dev>
References: <268290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268290#pullrequestreview-1738497896
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

All setuptools format builds should be converted to PEP517 builds when touching them.

Using `python setup.py install` is deprecated.
