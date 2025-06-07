From: "Noah765" <Noah765@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Sat, 07 Jun 2025 20:30:56 +0000
Message-ID: <413223.c2952985448@nixpkgs.nixlore.dev>
In-Reply-To: <413223@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#issuecomment-2952985448
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I know this needs to be used with flutterr. flutter can install it. Why is this needed?

It's useful to install this with Nix as part of devshells. I don't have Flutter installed on my system. Instead, I use devshells to install dependencies on a per-project basis. `rinf_cli` is one such dependency.
Additionally, `rinf_cli` is a Rust project that is usually installed with Cargo.
