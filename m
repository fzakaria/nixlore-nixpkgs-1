From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 09:55:27 +0000
Message-ID: <261727.c1768097216@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1768097216
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Imo this really should be up to individual builders like `buildRustPackage` to implement.

Then we'd have to separately implement the same thing for Cargo, Meson, the kernel, who knows what else?

The solution, again, is a wrapper, which would only need to be implemented once per compiler, not once per build system.
