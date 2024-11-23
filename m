From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 23 Nov 2024 06:47:32 +0000
Message-ID: <354543.c2495370921@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2495370921
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the update script could be a simple bash script grabbing the latest release's `SHA-256.txt` file and `fonts.json`

So eventually some sort of "algorithms" are still needed for the script? And the checksums JSON become similar to the one before refactoring, except for the removal of `nix-prefetch-url`...😂
