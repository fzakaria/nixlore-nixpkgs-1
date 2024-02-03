From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudatoolkit: add libglvnd to inputs
Date: Sat, 03 Feb 2024 03:29:04 +0000
Message-ID: <285527.rc1476930052@nixpkgs.nixlore.dev>
In-Reply-To: <285527.patch.83085e6381e0@nixpkgs.nixlore.dev>
References: <285527@nixpkgs.nixlore.dev> <285527.patch.83085e6381e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285527#discussion_r1476930052
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix

`libglvnd` sounds/is right, but which version exactly does this fix? We're relying on autoPatchelfHook to error out when we're missing dependencies and I don't recall seeing any related failures? I'll check it out
