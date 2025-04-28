From: "ezhevita" <ezhevita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk: cross-platform publishing from macOS is broken
Date: Mon, 28 Apr 2025 07:25:18 +0000
Message-ID: <400862.c2834226468@nixpkgs.nixlore.dev>
In-Reply-To: <400862@nixpkgs.nixlore.dev>
References: <400862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400862#issuecomment-2834226468
X-GitHub-Login: ezhevita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a potential fix in [#402047](https://github.com/NixOS/nixpkgs/pull/402047). Our darwin-specific code-signing hacks were running unconditionally.

Can confirm it fixes the issue for me, thank you! When can it be expected to be merged?
