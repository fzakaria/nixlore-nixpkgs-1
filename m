From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openal-soft: 1.24.2 -> 1.24.3, modernize
Date: Mon, 02 Jun 2025 13:09:39 +0000
Message-ID: <413216.c2930643386@nixpkgs.nixlore.dev>
In-Reply-To: <413216@nixpkgs.nixlore.dev>
References: <413216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413216#issuecomment-2930643386
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions!
While adding the `cmakeBool` stuff I also tried to remove the cross-compilation workaorund and it seems fine without it now?
Tested with `nix-build -A pkgsCross.aarch64-multiplatform.openalSoft`.

Also retargeted to staging because of the large number of affected packages.
