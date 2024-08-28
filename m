From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor vulkan errors on non-nixos distros
Date: Wed, 28 Aug 2024 17:09:33 +0000
Message-ID: <337761.c2315869470@nixpkgs.nixlore.dev>
In-Reply-To: <337761@nixpkgs.nixlore.dev>
References: <337761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337761#issuecomment-2315869470
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixVulkanIntel` is for any mesa-supported GPU drivers, including AMD. But yes, llvmpipe unfortunately means software rendering. Does the [upstream binary](https://github.com/zed-industries/zed/releases/download/v0.150.4/zed-linux-x86_64.tar.gz) provided by Zed itself work on your system?
