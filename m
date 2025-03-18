From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: sync kernel settings with upstream package
Date: Tue, 18 Mar 2025 10:47:59 +0000
Message-ID: <390364.rc2000741835@nixpkgs.nixlore.dev>
In-Reply-To: <390364.rc2000712076@nixpkgs.nixlore.dev>
References: <390364@nixpkgs.nixlore.dev> <390364.rc2000712076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390364#discussion_r2000741835
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix

Should be working now (I am building the kernel in my machine right now, so it means at least the configuration part is correctly). I also did some refactor to make it easier to override the options correctly in the future.
