From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Fri, 17 May 2024 05:59:50 +0000
Message-ID: <312273.c2116771181@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2116771181
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @birkb is there an easy way to determine the `vendorHash` value locally?

I haven't worked with the `vendorHash` as of now and the two examples that i have found do not look very user friendly. 
- https://github.com/colemickens/nixpkgs-wayland/blob/c9c4a80715557caf57f403038a267f3c20859424/update.sh#L87
- https://github.com/NixOS/nixpkgs/blob/ff8aa8b9ec0300ce770c7eb0e62a8f95a0d47f13/pkgs/by-name/in/incus/update.nu#L16

I would also opt for a `nix-build -A ko` as described by [RaghavSood](https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2116498260).
