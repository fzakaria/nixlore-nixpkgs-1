From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_testing.broadcom-sta
Date: Wed, 09 Apr 2025 21:16:24 +0000
Message-ID: <392949.c2791016505@nixpkgs.nixlore.dev>
In-Reply-To: <392949@nixpkgs.nixlore.dev>
References: <392949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392949#issuecomment-2791016505
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #379913 finally merged, its working again! Thanks @j0hax, not sure what the hold up was, or why the kernel got an update without these changes in nixos branch. Its not helping to have a newer kernel if the drivers aren't working.
