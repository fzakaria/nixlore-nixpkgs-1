From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Thu, 08 May 2025 20:09:15 +0000
Message-ID: <303597.c2864151691@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2864151691
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know... so more or less revert like this? #393977

This seems to break all nixpkgs integration tests on nix-darwin: https://github.com/NixOS/nixpkgs/commit/72155225aa62c6ac9bc67a1253079f140045511f#commitcomment-156643558
