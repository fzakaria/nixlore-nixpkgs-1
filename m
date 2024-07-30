From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Tue, 30 Jul 2024 16:33:29 +0000
Message-ID: <329450.rc1697259770@nixpkgs.nixlore.dev>
In-Reply-To: <329450.rc1697199417@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev> <329450.rc1697199417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#discussion_r1697259770
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh

I've made a tool to turn the nvidia-installer manifest into a json document listing all the files and where they should be installed. But I haven't had the time to turn it into a full installer.

https://github.com/Kiskae/nvidia.nix/blob/prototype/pkgs/nvidia-driver/nvidia-installer/parse-manifest.py
