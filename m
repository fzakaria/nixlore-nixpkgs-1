From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlivePackages: fix symlimk creation condition
Date: Mon, 03 Jun 2024 08:13:01 +0000
Message-ID: <316763.c2144552190@nixpkgs.nixlore.dev>
In-Reply-To: <316763@nixpkgs.nixlore.dev>
References: <316763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316763#issuecomment-2144552190
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, I’m not really sure. Perhaps running `nixpkgs-review pr` is good enough? Not much to test with packages that are simply symlinks to fonts aside from checking that dependent packages (e.g. iwona) still build.
