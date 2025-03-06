From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.cfn-lint
Date: Thu, 06 Mar 2025 17:05:29 +0000
Message-ID: <386855.c2704434539@nixpkgs.nixlore.dev>
In-Reply-To: <386855@nixpkgs.nixlore.dev>
References: <386855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386855#issuecomment-2704434539
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this failure running `nix-build --check -A python3Packages.cfn-lint` against the nixos-24.11 branch, specifically at commit 6af28b834dac. It seems odd to me that this was clearly built just fine on Hydra!
