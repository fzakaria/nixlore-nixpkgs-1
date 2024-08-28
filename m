From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 12:28:52 +0000
Message-ID: <327437.c2315189805@nixpkgs.nixlore.dev>
In-Reply-To: <327437@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#issuecomment-2315189805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sometimes it may not be trivial to choose to use numpy_2 in your Python setup

What means python setup here? You mean nix-shells or development setups or applications? If the former then this a bit low prio because that's not our main focus.

> Add a few new `-numpy_2` attributes for Python packages that support both numpy versions.

Why do we need to support both versions? Can't we upgrade to numpy 2 for things? What is blocking this?

>  In principal, more attributes could be added (these are just the ones that I personally felt the need for).

I don't think we want more of those or encourage people to add a numpy 2 variant for their favorite package.
