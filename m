From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage2: ensure / is owned by root
Date: Thu, 04 Jul 2024 14:41:06 +0000
Message-ID: <320643.c2209153048@nixpkgs.nixlore.dev>
In-Reply-To: <320643@nixpkgs.nixlore.dev>
References: <320643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320643#issuecomment-2209153048
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this wouldn't do anything about anything under / being owned by root, right?

Exactly. If root is the owner this is a noop.

> Could we maybe do something to stop people creating broken installations like this in the first place?

I found out this issue installing NixOS from a nix installation I had done in SteamOS, maybe the issue is that I formatted the partition that would be / using mkfs from there. That may have cause the issue when first mounting.
