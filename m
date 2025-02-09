From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bevy_cli: init at v0.1.0
Date: Sun, 09 Feb 2025 10:47:37 +0000
Message-ID: <380472.c2646172494@nixpkgs.nixlore.dev>
In-Reply-To: <380472@nixpkgs.nixlore.dev>
References: <380472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380472#issuecomment-2646172494
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bevy-cli is in a very early state. Just now I realized that the only desirable feature, `bevy_lint`, itsn't build with the `bevy_cli` package yet. Moreover, `bevy_lint` seems impossible to package in nix as of now since it requires a very specific version of the rust nightly toolchain, while nixpkgs only provides rust nightly for the latest rust version. I'll start implementing the package as a flake in the `bevy_cli` repository for now and wait until the project is stabler for upstreaming.
