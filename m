From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: 0.2.5 -> 0.2.15
Date: Thu, 07 Mar 2024 04:32:35 +0000
Message-ID: <293945.rc1515502596@nixpkgs.nixlore.dev>
In-Reply-To: <293945.patch.d580176db0cf@nixpkgs.nixlore.dev>
References: <293945@nixpkgs.nixlore.dev> <293945.patch.d580176db0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293945#discussion_r1515502596
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/Cargo.lock b/pkgs/development/tools/rust/cargo-leptos/Cargo.lock

Cargo.lock file can be dropped and replaced with `cargoHash` attribute
