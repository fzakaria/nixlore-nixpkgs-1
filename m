From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: preserve SAVE_CONFIG for nixos-managed config
Date: Wed, 08 Jan 2025 10:52:23 +0000
Message-ID: <370704.c2577375057@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704#issuecomment-2577375057
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, if you wanted to permanently persist something outside of your Nix config, you can add an include section in `settings` that points to a path that isn't manged by NixOS.

But I do want to have a default config!

Maybe this should just replace immutable config instead, as it basically retains the same semantics, yet fixing the SAVE_CONFIG problem?
