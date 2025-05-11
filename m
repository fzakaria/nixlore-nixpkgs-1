From: "kevincardona" <kevincardona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: failed to create vulkan instance (Nvidia)(x86_64)
Date: Sun, 11 May 2025 20:18:05 +0000
Message-ID: <393003.c2870178137@nixpkgs.nixlore.dev>
In-Reply-To: <393003@nixpkgs.nixlore.dev>
References: <393003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393003#issuecomment-2870178137
X-GitHub-Login: kevincardona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is in fact a difference. Installing via `programs.steam` (which you should do) pulls the graphics drivers from your system config into the Steam environment.

This saved me after an hour of frustration. Adding `programs.steam.enable = true;` to my configuration fixed it for me, thank you
