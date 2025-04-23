From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: 10.20241202 -> 10.20250416
Date: Wed, 23 Apr 2025 11:23:29 +0000
Message-ID: <400866.c2823963081@nixpkgs.nixlore.dev>
In-Reply-To: <400866@nixpkgs.nixlore.dev>
References: <400866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400866#issuecomment-2823963081
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@np, thank you for contributing to keeping git-annex maintained.

If you want to become a maintainer of that package please add yourself to the maintainer list in the hackage2nix-configuration/main.yaml file.

However, this PR is manually editing the auto-generated file hackage-packages.nix, if we would merge this it would just quickly be overriden by our automation.
