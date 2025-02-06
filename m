From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetch-cargo-vendor-util.py` doesn't use proxies
Date: Thu, 06 Feb 2025 13:37:44 +0000
Message-ID: <379829.c2639855340@nixpkgs.nixlore.dev>
In-Reply-To: <379829@nixpkgs.nixlore.dev>
References: <379829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379829#issuecomment-2639855340
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I thought so too.
But then I remembered a PR which tried to add this as a default to `fetchCargoVendor`, I just forgot about it.
(the PR was just a version bump of a random package)
