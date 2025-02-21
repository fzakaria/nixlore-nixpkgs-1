From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: add wasm32v1-none target
Date: Fri, 21 Feb 2025 09:06:14 +0000
Message-ID: <383765.c2673984680@nixpkgs.nixlore.dev>
In-Reply-To: <383765@nixpkgs.nixlore.dev>
References: <383765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383765#issuecomment-2673984680
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately this did not work since the rustc build system will by default try to build docs for all targets, including docs for std which will fail for `wasm32v1-none` since it's a no-std target. To workaround this I tried building rustc with `--disable-docs` which worked and the `wasm32v1-none` worked correctly to build polkadot. Not sure how to tune the rustc build to only build docs for std targets.

This should have been fixed in staging with https://github.com/NixOS/nixpkgs/pull/382166.
