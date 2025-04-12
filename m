From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update: default to nix-update-script
Date: Sat, 12 Apr 2025 16:31:35 +0000
Message-ID: <398131.c2798897247@nixpkgs.nixlore.dev>
In-Reply-To: <398131@nixpkgs.nixlore.dev>
References: <398131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398131#issuecomment-2798897247
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think it would make sense for @r-ryantm to default to using `nix-update` if it’s feasible. I don’t think `nixpkgs-update` really has any advantages in terms of its actual package update logic for any individual package.
