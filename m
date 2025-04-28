From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightlight: init
Date: Mon, 28 Apr 2025 18:31:12 +0000
Message-ID: <400178.c2836132022@nixpkgs.nixlore.dev>
In-Reply-To: <400178@nixpkgs.nixlore.dev>
References: <400178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400178#issuecomment-2836132022
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I need cargo from unstable. Otherwise I cannot use `cargo update` after setting `Cargo.toml` edition = 2024.
I've managed to clear up some storage space but I was failing to rebuild due to [this issue](https://github.com/NixOS/nixpkgs/pull/398849#issuecomment-2832612995) after a recent `nix flake update` invocation. I think it's fixed now upstream.
