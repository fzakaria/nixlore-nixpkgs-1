From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 3.1.1 -> 3.1.2
Date: Wed, 07 Feb 2024 11:05:01 +0000
Message-ID: <286818.c1931806476@nixpkgs.nixlore.dev>
In-Reply-To: <286818@nixpkgs.nixlore.dev>
References: <286818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286818#issuecomment-1931806476
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the python module needs to be marked broken as well: https://hydra.nixos.org/build/247921960

But the python module only fails because of its broken `mujoco` dependency right ? In this case, it should not itself be marked as broken ?
