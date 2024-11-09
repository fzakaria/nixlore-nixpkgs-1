From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.23.2 -> 1.24.0
Date: Sat, 09 Nov 2024 16:17:32 +0000
Message-ID: <354635.c2466272966@nixpkgs.nixlore.dev>
In-Reply-To: <354635@nixpkgs.nixlore.dev>
References: <354635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354635#issuecomment-2466272966
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question is: Is this acceptable for staging-next? Otherwise it won't land in 24.11.
I tried only applying the second commit but ran into the same problem as https://github.com/NixOS/nixpkgs/issues/354166, even after adding `distutils` to `build-system`.
cc @NixOS/nixos-release-managers
