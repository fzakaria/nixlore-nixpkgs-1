From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.12.7 -> 0.12.16
Date: Sun, 04 Aug 2024 10:51:40 +0000
Message-ID: <331366.c2267497984@nixpkgs.nixlore.dev>
In-Reply-To: <331366@nixpkgs.nixlore.dev>
References: <331366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331366#issuecomment-2267497984
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite see how that PR affects this PR?

As I said, it's

> in order to avoid re-applying those workarounds here

Namely setting `TURBO_TELEMETRY_DEBUG` to avoid network requests. Pulling in nixpkgs' `turbo` also helps avoid any issues with the pre-compiled binary installed by pnpm -- similar to `cargo-tauri`
