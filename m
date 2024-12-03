From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 21:08:45 +0000
Message-ID: <361450.c2515554747@nixpkgs.nixlore.dev>
In-Reply-To: <361450@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#issuecomment-2515554747
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually prefer separate PRs grouped by logical change, so if something goes wrong it's easier to pinpoint the change that broke something.

I also am not fond of the last 2 commits which just use nixfmt to format the deps files since that's still under discussion on that other issue, with valid points against doing it.
