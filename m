From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove test & runtime dependencies from build time closure tracking issue
Date: Fri, 03 Jan 2025 23:00:03 +0000
Message-ID: <272178.c2569913756@nixpkgs.nixlore.dev>
In-Reply-To: <272178@nixpkgs.nixlore.dev>
References: <272178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272178#issuecomment-2569913756
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This effort is fundamentally incompatible with what nixpkgs is doing.

With what the current `python3Packages` are doing, as such nixpkgs is not incompatible with selective late-binding.

I think one approach to probe (I'll try when I can) is putting together a pyproject-nix-style package set under a completely different name (meaning like `python3PackagesNG`) denying any compatibility expectations concerning the existing `python3Packages`
