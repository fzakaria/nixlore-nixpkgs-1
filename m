From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looking-glass-client: B7-rc1 -> B7
Date: Thu, 06 Mar 2025 08:29:12 +0000
Message-ID: <387491.c2703147713@nixpkgs.nixlore.dev>
In-Reply-To: <387491@nixpkgs.nixlore.dev>
References: <387491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387491#issuecomment-2703147713
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The related [kvmfr](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/kvmfr/default.nix#L48) package will also need to be updated as it uses the src from this package and currently contains patches, that are already included in the B7 source
