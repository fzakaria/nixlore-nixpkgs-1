From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Mon, 02 Dec 2024 17:25:41 +0000
Message-ID: <355847.c2512225294@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2512225294
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has it been raised somewhere already that github actions workflows won't run on PRs created by @github-actions? e.g. automated backports triggered using labels like `backport release-24.11`. whether or not automated PR contents can be trusted implicitly, still maintainers of changed should be pinged, when that's implemented with GHA.
