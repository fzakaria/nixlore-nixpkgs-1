From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Thu, 27 Jun 2024 15:09:53 +0000
Message-ID: <319008.c2194976329@nixpkgs.nixlore.dev>
In-Reply-To: <319008@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#issuecomment-2194976329
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state:
- [x] Normal build -> OK for all platforms (except for `x86_64-darwin` because it doesn't have `darwin.apple_sdk.frameworks.MetalPerformanceShaders`)
- [x] `cuda` -> OK on both `x86_64-linux` and `aarch64-linux`
- [ ] `mkl` -> broken (complains about missing symbols)
