From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Fri, 12 Jan 2024 00:25:25 +0000
Message-ID: <274319.c1888192855@nixpkgs.nixlore.dev>
In-Reply-To: <274319@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#issuecomment-1888192855
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going through https://github.com/NixOS/nixpkgs/pull/280386 I see that `cuda-library-samples` still contain `optionalAttrs` (e.g. they're confusingly missing in `nix-instantiate` in the linked PR)
