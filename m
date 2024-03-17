From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Sun, 17 Mar 2024 23:48:01 +0000
Message-ID: <293296.c2002663213@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002663213
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just gave that expression a test with the latest drivers (with `package = config.boot.kernelPackages.nvidiaPackages.latest` and not `package = config.boot.kernelPackages.nvidiaPackages.vulkan_beta``) but it sadly still crashes with that same error `GLFW error 65548: Wayland: The platform does not support setting the window icon`
PrismLauncher config showing it's using the PR glfw version
![image](https://github.com/NixOS/nixpkgs/assets/7191115/b6e034d0-8553-427f-a356-21e7a59f57f4)

Quick question, what specific NixOS unstable commit you're using specifically? I wonder if that could be affecting it (since I'm using `nixos-unstable-small` nixpkgs and it's currently at `24.05.20240315.2bcf18c`
