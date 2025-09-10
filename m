From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Wed, 10 Sep 2025 19:50:14 +0000
Message-ID: <397211.c3276304667@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#issuecomment-3276304667
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build command for Darwin:
`ALLOW_UNSUPPORTED_SYSTEM=1 NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -E 'with import <nixpkgs> { }; callPackage pkgs/by-name/se/segger-jlink/package.nix { acceptLicense = true; }'`
