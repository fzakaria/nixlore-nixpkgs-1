From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.25.1 -> 0.26.0, update nixos module and test accordingly
Date: Sun, 01 Jun 2025 22:33:52 +0000
Message-ID: <407644.c2928027272@nixpkgs.nixlore.dev>
In-Reply-To: <407644@nixpkgs.nixlore.dev>
References: <407644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407644#issuecomment-2928027272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why didn't we `dns.override_local_dns = false` by default so this isn't a breaking change?
See https://github.com/juanfont/headscale/blob/b8044c29ddc59d9c6346337d589b73a7e5b0511e/CHANGELOG.md#other-breaking-changes
