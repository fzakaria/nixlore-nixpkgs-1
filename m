From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Sat, 15 Jun 2024 17:12:57 +0000
Message-ID: <320084.c2170383680@nixpkgs.nixlore.dev>
In-Reply-To: <320084@nixpkgs.nixlore.dev>
References: <320084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320084#issuecomment-2170383680
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More about the build error here: https://github.com/NixOS/nixpkgs/pull/303233#issuecomment-2048650618

The Swift package is in `crates/live_kit_client/LiveKitBridge` - perhaps removing `xcrun` and adding `swift swiftpm` to the build inputs may fix this.
Another possibility is to integrate `swiftpm2nix`.
