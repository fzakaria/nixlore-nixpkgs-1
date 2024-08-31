From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor vulkan errors on non-nixos distros
Date: Sat, 31 Aug 2024 00:59:43 +0000
Message-ID: <337761.c2322642729@nixpkgs.nixlore.dev>
In-Reply-To: <337761@nixpkgs.nixlore.dev>
References: <337761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337761#issuecomment-2322642729
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixVulkanIntel` is for any mesa-supported GPU drivers, including AMD. But yes, llvmpipe unfortunately means software rendering. Does the [upstream binary](https://github.com/zed-industries/zed/releases/download/v0.150.4/zed-linux-x86_64.tar.gz) provided by Zed itself work on your system?

yeah the upstream binary does indeed work correctly. another interesting note is without nixVulkanIntel it won't even start the gui, but with it, it at least starts in software rending mod ewith llvmpipe
