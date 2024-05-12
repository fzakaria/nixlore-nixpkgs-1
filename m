From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dask-yarn: mark as unsupported on python 3.12
Date: Sun, 12 May 2024 03:31:44 +0000
Message-ID: <310935.c2106105044@nixpkgs.nixlore.dev>
In-Reply-To: <310935@nixpkgs.nixlore.dev>
References: <310935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310935#issuecomment-2106105044
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versioneer supports python 3.12. The issue here is that the bundled versioneer.py in the repo is outdated. This can be fixed similar to this PR for skein: https://github.com/NixOS/nixpkgs/pull/310218/files#diff-86ca46f8580a8a9246614cee5e1fdba5b0a78aef74ab8ae283fe9fa6b588d2feR51
