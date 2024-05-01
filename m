From: "sky1e" <sky1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 01 May 2024 18:28:14 +0000
Message-ID: <308283.c2088887689@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2088887689
X-GitHub-Login: sky1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/1207d1b4ac411eda37b97d91b2d535e20a6cd6fd/pkgs/build-support/setup-hooks/install-shell-files.sh#L92-L95
The `installShellCompletion` command documentation should be updated to not recommend this.
