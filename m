From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 03 Jan 2024 00:42:15 +0000
Message-ID: <264621.c1874728027@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1874728027
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since OBS Studio needs `libvpl` (formerly oneVPL) to build now and this PR targets `staging`, would you consider either:

1. Opening a new PR targeting `master` just to package `libvpl` and not touching other packages
2. Being okay with the `libvpl` package definition from https://github.com/NixOS/nixpkgs/pull/275544 getting merged

And then rebasing this PR on top of one of those changes?
