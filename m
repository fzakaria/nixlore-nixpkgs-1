From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-mypy: fix build
Date: Sun, 11 Feb 2024 00:10:21 +0000
Message-ID: <287900.c1937363569@nixpkgs.nixlore.dev>
In-Reply-To: <287900@nixpkgs.nixlore.dev>
References: <287900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287900#issuecomment-1937363569
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replace the format with `pyproject = true`, add `setuptools` to `nativeBuildInputs` and expand the list into one item per line.

Done :D I'll do the same cleanup for the other PR's in the future as well.
