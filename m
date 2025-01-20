From: "coffeeispower" <coffeeispower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/php/builders/v2: copy installer-paths to the output
Date: Mon, 20 Jan 2025 14:36:24 +0000
Message-ID: <375311.c2602587545@nixpkgs.nixlore.dev>
In-Reply-To: <375311@nixpkgs.nixlore.dev>
References: <375311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375311#issuecomment-2602587545
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this supposed to be taken in account by the `composer/installers` plugin? Are we ignoring it somehow?

It installs to the build directory, not the output, so we do need to copy all packages to the output
