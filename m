From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: disable broken/flaky tests
Date: Tue, 01 Jul 2025 02:01:29 +0000
Message-ID: <421324.c3021441967@nixpkgs.nixlore.dev>
In-Reply-To: <421324@nixpkgs.nixlore.dev>
References: <421324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421324#issuecomment-3021441967
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `aider-chat` failures on Darwin are due to `texlive-bin-big-2025` ~~failing to build (linker error). I'm seeing this problem across Darwin packages.~~ fixed in #421260
