From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: failed to create vulkan instance (Nvidia)(x86_64)
Date: Tue, 11 Nov 2025 11:50:21 +0000
Message-ID: <393003.c3516507149@nixpkgs.nixlore.dev>
In-Reply-To: <393003@nixpkgs.nixlore.dev>
References: <393003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393003#issuecomment-3516507149
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as the solution is installing Steam through `programs.steam.enable = true;` instead of just adding `pkgs.steam` to your system / home packages.
