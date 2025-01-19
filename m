From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: ps always reports failure exit code
Date: Sun, 19 Jan 2025 00:18:11 +0000
Message-ID: <374909.c2600334598@nixpkgs.nixlore.dev>
In-Reply-To: <374909@nixpkgs.nixlore.dev>
References: <374909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374909#issuecomment-2600334598
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is one of those things we package even though it’s useless because we can’t sign it with entitlements. We should probably just not package it.
