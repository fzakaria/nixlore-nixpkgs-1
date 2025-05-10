From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: failed to create vulkan instance (Nvidia)(x86_64)
Date: Sat, 10 May 2025 16:31:10 +0000
Message-ID: <393003.c2869005336@nixpkgs.nixlore.dev>
In-Reply-To: <393003@nixpkgs.nixlore.dev>
References: <393003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393003#issuecomment-2869005336
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is in fact a difference. Installing via `programs.steam` (which you should do) pulls the graphics drivers from your system config into the Steam environment.
