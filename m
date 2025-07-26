From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lgogdownloader: disable GUI by default and enable build on darwin
Date: Sat, 26 Jul 2025 10:34:11 +0000
Message-ID: <396299.c3121601546@nixpkgs.nixlore.dev>
In-Reply-To: <396299@nixpkgs.nixlore.dev>
References: <396299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396299#issuecomment-3121601546
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest force-push, I changed the configuration so that Darwin support is only enabled when `enableGui = false`. Previously, Darwin was generally enabled by default.

I mostly use lgogdownloader via the CLI, which is also how it’s primarily advertised (e.g., in usage examples). What if we made the GUI optional instead, defaulting to `enableGui ? false` rather than `true`?
