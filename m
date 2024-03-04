From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.gymnasium: temporarily disable pygame-related tests
Date: Mon, 04 Mar 2024 11:06:09 +0000
Message-ID: <293194.c1976331275@nixpkgs.nixlore.dev>
In-Reply-To: <293194@nixpkgs.nixlore.dev>
References: <293194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293194#issuecomment-1976331275
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293194` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.torchrl
- python311Packages.torchrl.dist

  4 packages built:

- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.skrl
- python311Packages.skrl.dist
