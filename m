From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Radicle-cli: 0.6.1 -> 1.0.0-rc8
Date: Thu, 04 Apr 2024 12:56:01 +0000
Message-ID: <301511.c2037141303@nixpkgs.nixlore.dev>
In-Reply-To: <301511@nixpkgs.nixlore.dev>
References: <301511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301511#issuecomment-2037141303
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FTR: [#244417 (comment)](https://github.com/NixOS/nixpkgs/pull/244417#issuecomment-1900884859)

I'm not sure why this old MR got closed. Version 0.9 is compatible with the current network from my minimal testing. Although radicle's installation script installs 1.0.0-rc2 that version requires Rust 1.77, which hasn't been packaged in nixpkgs yet, so I held off from it.

If we want the latest rc version, we can hold off until https://github.com/NixOS/nixpkgs/pull/298340 lands, and I can update this MR to package 1.0.0-rc2.
