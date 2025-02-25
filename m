From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Tue, 25 Feb 2025 16:14:35 +0000
Message-ID: <384229.c2682537387@nixpkgs.nixlore.dev>
In-Reply-To: <384229@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#issuecomment-2682537387
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be worried people would pick it up as a default.

We could try to prevent that via documentation and reviews, or maybe we could call one `goToolchainBuildModule` or something.
