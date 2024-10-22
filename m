From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use the same config file name for cargo-setup-hook and fetch-cargo-tarball
Date: Tue, 22 Oct 2024 11:08:20 +0000
Message-ID: <350446.c2428986061@nixpkgs.nixlore.dev>
In-Reply-To: <350446@nixpkgs.nixlore.dev>
References: <350446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350446#issuecomment-2428986061
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point isn't to use `config.toml`, but rather to use the same in both places. I understand the point of keeping `config`, but the current situation is currently broken with private registries.

Do you think an alternative where `cargo-setup-hook` checks both places to decide whether to take a default config would work?
