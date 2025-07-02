From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: 25.01 -> 25.08, mlt: 7.30 -> 7.32, fix mlt-qt6 in shotcut
Date: Wed, 02 Jul 2025 22:16:21 +0000
Message-ID: <421788.c3029468253@nixpkgs.nixlore.dev>
In-Reply-To: <421788@nixpkgs.nixlore.dev>
References: <421788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421788#issuecomment-3029468253
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `nix-build -I nixpkgs=flake:nixpkgs/e4633ab26454 --expr 'with import <nixpkgs> { config.cudaSupport = true; }; pkgs.mlt'` work for you?

I see, it fails.

But it succeeds with `nixpkgs=flake:github:woffs/nixpkgs/shotcut-25.05` (this PR) and even with `nixpkgs=flake:github:woffs/nixpkgs/shotcut-25.05-bpo` (this PR, backported to release-25.05). :slightly_smiling_face:
