From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.unsloth: 2025.4.1 -> 2025.5.9
Date: Fri, 16 May 2025 09:14:29 +0000
Message-ID: <407424.rc2092670516@nixpkgs.nixlore.dev>
In-Reply-To: <407424.rc2091862237@nixpkgs.nixlore.dev>
References: <407424@nixpkgs.nixlore.dev> <407424.rc2091862237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407424#discussion_r2092670516
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix

They have an unusual way to declare dependencies, where everything is optional but almost all depend on `unsloth[huggingface]`. The dependencies declared in this Nix package are those required to build and import the package.

Reference: https://github.com/unslothai/unsloth/blob/main/pyproject.toml
