From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.click
Date: Sat, 25 Nov 2023 01:06:22 +0000
Message-ID: <269506.c1826174396@nixpkgs.nixlore.dev>
In-Reply-To: <269506@nixpkgs.nixlore.dev>
References: <269506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269506#issuecomment-1826174396
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely due to a setting like formD normalization on the relevant pool. Can't recommend enabling any normalization when building on ZFS.
