From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add warning for configuration file copy in flake systems
Date: Thu, 28 Nov 2024 18:02:15 +0000
Message-ID: <357824.r2468673501@nixpkgs.nixlore.dev>
In-Reply-To: <357824@nixpkgs.nixlore.dev>
References: <357824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357824#pullrequestreview-2468673501
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider adding module warning. When system is evaluated from a flake, `config.nixpkgs.flake.source` is defined, [here](https://github.com/NixOS/nixpkgs/blob/aa912dbb9570dcf7534e5ce7a3eea32b264db688/flake.nix#L74).
