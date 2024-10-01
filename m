From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt does not start: ModuleNotFoundError: No module named 'openshot'
Date: Tue, 01 Oct 2024 08:49:28 +0000
Message-ID: <345314.c2385181788@nixpkgs.nixlore.dev>
In-Reply-To: <345314@nixpkgs.nixlore.dev>
References: <345314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345314#issuecomment-2385181788
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raas . I found a good version in latest stable:

`nix run github:nixos/nixpkgs/nixos-24.05#openshot-qt` << this one works for me. Does it work for you?
