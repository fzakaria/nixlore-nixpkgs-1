From: "KyleKrein" <KyleKrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: satty fails to start with Wayland protocol error on nixpkgs-unstable
Date: Thu, 28 Nov 2024 19:28:46 +0000
Message-ID: <359069.c2506680730@nixpkgs.nixlore.dev>
In-Reply-To: <359069@nixpkgs.nixlore.dev>
References: <359069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359069#issuecomment-2506680730
X-GitHub-Login: KyleKrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on Macbook air M1. I use [this version with Vulkan drivers](https://github.com/zzywysm/nixos-asahi/tree/supreme-asahi-6.11). The solution with the environmental variable helps.
