From: "Mirsario" <Mirsario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: failed to create vulkan instance (Nvidia)(x86_64)
Date: Thu, 24 Apr 2025 20:46:14 +0000
Message-ID: <393003.c2828820697@nixpkgs.nixlore.dev>
In-Reply-To: <393003@nixpkgs.nixlore.dev>
References: <393003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393003#issuecomment-2828820697
X-GitHub-Login: Mirsario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens for me in the exact same way, on both the newer (`latest`/`stable`) `570.133.07` proprietaries, and the above-mentioned `570.123.07` which I was able to get via the `vulkan_beta` driver branch. Kernel `6.12.24`, on Gnome Wayland DE, latest unstable. I'm out of ideas, would appreciate others'.
My `vulkaninfo` output in case something is horribly wrong  there: [vulkan.txt](https://github.com/user-attachments/files/19898768/vulkan.txt)
