From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.2
Date: Sun, 11 May 2025 19:42:33 +0000
Message-ID: <402163.c2870066810@nixpkgs.nixlore.dev>
In-Reply-To: <402163@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163#issuecomment-2870066810
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz if you're wondering why I used `installCheckPhase` and not `checkPhase`, see https://github.com/NixOS/nixpkgs/blob/7c14e075ea325fcd75e06a99b145dbf13ad2b73b/pkgs/development/interpreters/python/mk-python-derivation.nix#L388 and https://github.com/NixOS/nixpkgs/blob/7c14e075ea325fcd75e06a99b145dbf13ad2b73b/pkgs/development/interpreters/python/mk-python-derivation.nix#L389
