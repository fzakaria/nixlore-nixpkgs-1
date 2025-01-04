From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.stdenv: condition on `config.allowAliases`
Date: Sat, 04 Jan 2025 02:57:20 +0000
Message-ID: <370783.r2529877445@nixpkgs.nixlore.dev>
In-Reply-To: <370783@nixpkgs.nixlore.dev>
References: <370783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370783#pullrequestreview-2529877445
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inherit config in all-packages.nix?
