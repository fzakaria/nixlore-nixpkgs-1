From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pikepdf: 8.14.0 -> 8.15.1
Date: Sun, 26 May 2024 18:56:11 +0000
Message-ID: <308625.r2079771009@nixpkgs.nixlore.dev>
In-Reply-To: <308625@nixpkgs.nixlore.dev>
References: <308625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308625#pullrequestreview-2079771009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably fetch https://github.com/pikepdf/pikepdf/commit/7f3c540f4904a19cec4363bbd13e93085ee5b72d instead or just update to 8.15.1 or drop the python version specific constraint.

I think the current conditional pythonRelaxDeps is a bit confusing.
