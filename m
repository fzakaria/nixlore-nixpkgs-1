From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.pip from `master` fails due to `tomli` missing for `sphinx`
Date: Sun, 05 May 2024 17:37:53 +0000
Message-ID: <308864.c2094889215@nixpkgs.nixlore.dev>
In-Reply-To: <308864@nixpkgs.nixlore.dev>
References: <308864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308864#issuecomment-2094889215
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by commit `5dac1ed` from #309235. Leaving this open until that PR is merged and the fix is confirmed.
