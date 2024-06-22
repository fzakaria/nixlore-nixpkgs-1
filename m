From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resvg: 0.41.0 -> 0.42.0
Date: Sat, 22 Jun 2024 23:06:40 +0000
Message-ID: <316461.c2184234950@nixpkgs.nixlore.dev>
In-Reply-To: <316461@nixpkgs.nixlore.dev>
References: <316461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316461#issuecomment-2184234950
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about patching in a `cargo.lock` file and using `cargoDeps` ([ref](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#compiling-non-rust-packages-that-include-rust-code-compiling-non-rust-packages-that-include-rust-code)), then using a wrapper where the shell uses `resvg` version `0.41.0` if we are in need of a permanent fix. Since you are working on it, I will instead hold off and await an update from your side. In the meantime, I have attached a flake to #321850 to provide a workaround.
