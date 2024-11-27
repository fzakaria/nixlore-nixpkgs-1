From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] opensc: 0.25.1 -> 0.26.0
Date: Wed, 27 Nov 2024 08:31:03 +0000
Message-ID: <355910.c2503235403@nixpkgs.nixlore.dev>
In-Reply-To: <355910@nixpkgs.nixlore.dev>
References: <355910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355910#issuecomment-2503235403
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. I guess the patch is simple enough to maintain it. Note that support for these MICARDO cards is still around if you add `old` to `card_drivers` in the configuration file. So technically it's not necessary but the user experience is nicer for sure if you don't have to change your configuration file.
