From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cargo-public-api: add `rustup` to `buildInputs`
Date: Fri, 16 May 2025 14:33:31 +0000
Message-ID: <407570.c2886899269@nixpkgs.nixlore.dev>
In-Reply-To: <407570@nixpkgs.nixlore.dev>
References: <407570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407570#issuecomment-2886899269
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that most nix/os users do not use rustup, and I am pretty sure that rustup then starts downloading a rust toolchain into the users home directory, which is not what users want (at least I don't want this).
