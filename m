From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: brscan4
Date: Wed, 07 Feb 2024 11:43:31 +0000
Message-ID: <270505.c1931868766@nixpkgs.nixlore.dev>
In-Reply-To: <270505@nixpkgs.nixlore.dev>
References: <270505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270505#issuecomment-1931868766
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos.wiki documentation seems wrong. Please remove `<nixpkgs/nixos/modules/services/hardware/sane_extra_backends/brscan4.nix>` in `imports` and try again. This issue doesn't seem to be related to brscan anyway, and is not a build failure.
