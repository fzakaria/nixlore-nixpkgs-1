From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: Add timeout-multiplier
Date: Mon, 18 Nov 2024 10:33:29 +0000
Message-ID: <356589.c2482630909@nixpkgs.nixlore.dev>
In-Reply-To: <356589@nixpkgs.nixlore.dev>
References: <356589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356589#issuecomment-2482630909
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there is one meaningful potential downside: people testing their Meson‐built software with Nix may not realize they need to adjust their timeouts for non‐Nix users.
