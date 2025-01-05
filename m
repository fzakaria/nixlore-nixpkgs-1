From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_latest{,open}: alias to nvidiaPackages.latest
Date: Sun, 05 Jan 2025 11:40:07 +0000
Message-ID: <370568.c2571595656@nixpkgs.nixlore.dev>
In-Reply-To: <370568@nixpkgs.nixlore.dev>
References: <370568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370568#issuecomment-2571595656
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nom-build -A linuxKernel.packages.linux_5_4.nvidiaPackages.latest` is already broken on master, so there are no regressions
