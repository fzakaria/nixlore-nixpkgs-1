From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: preserve SAVE_CONFIG for nixos-managed config
Date: Wed, 08 Jan 2025 15:10:39 +0000
Message-ID: <370704.c2577911851@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704#issuecomment-2577911851
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I do want to have a default config!

I'm not really sure what you mean by that, I think there might be a misunderstanding? With this PR, what I mentioned would still allow for a default config.

> Maybe this should just replace immutable config instead, as it basically retains the same semantics, yet fixing the SAVE_CONFIG problem?

I think this PR already does this? (but I feel unclear on what you meant earlier, so I might be missing something)

You got me thinking though, maybe it would be simpler to patch klipper to automatically include `/etc/printer.cfg` as a default config? That way we wouldn't have to do this weird workaround to merge an immutable config into a mutable one.
