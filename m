From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: 0.34.1 -> 0.35.1
Date: Sun, 11 Feb 2024 21:26:17 +0000
Message-ID: <288032.c1937875265@nixpkgs.nixlore.dev>
In-Reply-To: <288032@nixpkgs.nixlore.dev>
References: <288032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288032#issuecomment-1937875265
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages failed to build:
>
>   * linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
>   * linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig)

Already broken on the base branch, so not a regression.
