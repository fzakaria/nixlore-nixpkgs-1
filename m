From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Fri, 16 May 2025 08:40:27 +0000
Message-ID: <392673.c2886046774@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2886046774
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie @max06 try this for the libselinux problem https://github.com/Cryolitia/nixos-config/commit/b36b19b872bb7beec0fabe5c00c0af890ca45482#diff-782d3a16aaf6b7b9241503a981a3b987eea9bb3e1b00e3008e803647ad30ff69
