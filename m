From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.xpadneo: fix build
Date: Thu, 23 Jan 2025 00:04:12 +0000
Message-ID: <375845.c2608522721@nixpkgs.nixlore.dev>
In-Reply-To: <375845@nixpkgs.nixlore.dev>
References: <375845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375845#issuecomment-2608522721
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks for tracking down this issue @Bot-wxt1221! I think it might be better to find a more general solution though rather than adding this to each package affected by #375605.
