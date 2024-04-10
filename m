From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mujoco: 3.1.3 -> 3.1.4
Date: Wed, 10 Apr 2024 23:21:36 +0000
Message-ID: <303236.c2048588228@nixpkgs.nixlore.dev>
In-Reply-To: <303236@nixpkgs.nixlore.dev>
References: <303236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303236#issuecomment-2048588228
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 303236` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  5 packages built:

- mujoco
- python311Packages.mujoco
- python311Packages.mujoco.dist
- python312Packages.mujoco
- python312Packages.mujoco.dist
