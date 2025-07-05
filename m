From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: bump electron and pnpm version with adjusted updateScript
Date: Sat, 05 Jul 2025 18:05:02 +0000
Message-ID: <407982.c3039508105@nixpkgs.nixlore.dev>
In-Reply-To: <407982@nixpkgs.nixlore.dev>
References: <407982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407982#issuecomment-3039508105
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since backporting the Electron 34 EOL PR https://github.com/NixOS/nixpkgs/pull/421203, podman-desktop has been raising an error. Therefore, is it reasonable to also backport this PR?

podman-desktop on nixos-25.05 remains on version 1.18.1

https://github.com/NixOS/nixpkgs/blob/7a732ed41ca0dd64b4b71b563ab9805a80a7d693/pkgs/by-name/po/podman-desktop/package.nix#L20
