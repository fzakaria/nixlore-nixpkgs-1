From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Sat, 09 Nov 2024 18:55:44 +0000
Message-ID: <352070.rc1835488048@nixpkgs.nixlore.dev>
In-Reply-To: <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev> <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#discussion_r1835488048
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix

Package needs to be referenced in `pkgs/top-level/linux-kernels.nix`.
