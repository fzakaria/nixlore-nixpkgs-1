From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Sun, 08 Dec 2024 10:32:47 +0000
Message-ID: <319838.c2525580233@nixpkgs.nixlore.dev>
In-Reply-To: <319838@nixpkgs.nixlore.dev>
References: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838#issuecomment-2525580233
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 24.11 bumblebee works again with the default kernel.
legacy_390 has been patched for kernel 6.6, and is now only marked as broken for kernels >= 6.11.
https://github.com/NixOS/nixpkgs/blob/4dc2fc4e62dbf62b84132fe526356fbac7b03541/pkgs/os-specific/linux/nvidia-x11/default.nix#L148
