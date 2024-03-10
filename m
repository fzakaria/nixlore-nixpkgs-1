From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: re-fetch upon version changes
Date: Sun, 10 Mar 2024 20:50:38 +0000
Message-ID: <294068.c1987358150@nixpkgs.nixlore.dev>
In-Reply-To: <294068@nixpkgs.nixlore.dev>
References: <294068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294068#issuecomment-1987358150
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Manual run on my `x86_64-linux` NixOS laptop succeeded.

Command: `nix-build --arg pkgs "import ./. {}" ./lib/tests/release.nix --no-out-link`
