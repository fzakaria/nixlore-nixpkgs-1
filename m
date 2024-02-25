From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/traefik: use formats.toml to generate config
Date: Sun, 25 Feb 2024 22:04:55 +0000
Message-ID: <291432.c1963076365@nixpkgs.nixlore.dev>
In-Reply-To: <291432@nixpkgs.nixlore.dev>
References: <291432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291432#issuecomment-1963076365
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing this on an actual workload, I run into an infinite recursion when evaluating `services.traefik.staticConfigFile`. This does not happen with `nixosTests.traefik` :thinking:
