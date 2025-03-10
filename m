From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 18:17:42 +0000
Message-ID: <388749.c2711447908@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711447908
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ecc-rs` also needs `sed` and `sh`: https://github.com/eunomia-bpf/eunomia-bpf/blob/291304bf415817d2f5b46a3655d9f9594b8672a6/compiler/cmd/src/config/mod.rs#L215 and https://github.com/sagiegurari/run_script/blob/d7abcffdcf314b907bb2325a4c0f6698f96f93f6/src/runner.rs#L172

These should be included in stdenv I think
