From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.vulkan_beta: 550.40.79 -> 550.40.80
Date: Sat, 23 Nov 2024 19:57:09 +0000
Message-ID: <358235.c2495637179@nixpkgs.nixlore.dev>
In-Reply-To: <358235@nixpkgs.nixlore.dev>
References: <358235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358235#issuecomment-2495637179
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #358047 doesn't fix build failures but a runtime failure to access the DRM device.

Ah, I didn't realize the beta driver contained code that would break independently of the other branches.
Looks like https://github.com/NVIDIA/open-gpu-kernel-modules/issues/708 fixes the issue with `latest`/`vulkan_beta`
