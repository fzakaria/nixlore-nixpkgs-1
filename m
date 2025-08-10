From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Sun, 10 Aug 2025 10:08:15 +0000
Message-ID: <413255.c3172521105@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3172521105
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to ask in this post, but do we need a NixOS rootfs to run OpenGL/Vulkan-related applications?
>  I tried this recipe on my Rockchip RK3588 board, but glxinfo (x86_64 ELF) does not work with library forwarding.

FEX isn't designed to work without a RootFS, so this is expected. Library forwarding only removes the need for having x86 GL/Vulkan drivers (and other forwarded libraries) in the rootfs.
