From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64Packages.unstable: 9.4 -> 9.5
Date: Fri, 05 Apr 2024 15:02:00 +0000
Message-ID: <298536.c2040033546@nixpkgs.nixlore.dev>
In-Reply-To: <298536@nixpkgs.nixlore.dev>
References: <298536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298536#issuecomment-2040033546
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
This change broke yabridge and yabridgectl as they don't support wine 9.5 yet.
Any suggestions on how to solve this without manually overriding the wine version in user configs?
I also made an issue for it here: (https://github.com/NixOS/nixpkgs/issues/300755)
