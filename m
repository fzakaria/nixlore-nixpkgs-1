From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: lockFile does not escape git branches as expected
Date: Tue, 07 Jan 2025 05:57:39 +0000
Message-ID: <371692.c2574450164@nixpkgs.nixlore.dev>
In-Reply-To: <371692@nixpkgs.nixlore.dev>
References: <371692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371692#issuecomment-2574450164
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[package]
# Force use of lockfile v3
rust-version = "1.82"
```

In the `Cargo.toml` seems to be the best workaround available for now. This causes cargo to stick with lockfile v3.
