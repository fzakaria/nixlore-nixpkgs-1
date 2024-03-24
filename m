From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix cross compilation
Date: Sun, 24 Mar 2024 17:12:06 +0000
Message-ID: <298001.c2016875088@nixpkgs.nixlore.dev>
In-Reply-To: <298001@nixpkgs.nixlore.dev>
References: <298001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298001#issuecomment-2016875088
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using 
`nix-build -E 'with import /path/to/nixpkgs {}; pkgsCross.aarch64-multiplatform.gnupg.override { enableMinimal = true;}'`
and everything looks good.
