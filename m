From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: fix build failure with shell completion
Date: Tue, 16 Jul 2024 09:27:08 +0000
Message-ID: <326008.c2230435894@nixpkgs.nixlore.dev>
In-Reply-To: <326008@nixpkgs.nixlore.dev>
References: <326008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326008#issuecomment-2230435894
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good now, tested the build with `nix build .#doppler` (on `x86_64-linux`) and `nix build .#pkgsCross.aarch64-multiplatform.doppler`.
