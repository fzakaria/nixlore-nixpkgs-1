From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [24.05] Backport latest kernel updates
Date: Wed, 18 Dec 2024 15:55:31 +0000
Message-ID: <356944.c2551695187@nixpkgs.nixlore.dev>
In-Reply-To: <356944@nixpkgs.nixlore.dev>
References: <356944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356944#issuecomment-2551695187
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not clear on why yet, but it looks like this manual backport broke xpadneo on `linuxPackages_latest`, even though it's working in nixos-unstable.

See #366090.
