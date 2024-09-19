From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugins: pinned to nix 2.18
Date: Thu, 19 Sep 2024 19:51:05 +0000
Message-ID: <343043.c2362055197@nixpkgs.nixlore.dev>
In-Reply-To: <343043@nixpkgs.nixlore.dev>
References: <343043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343043#issuecomment-2362055197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm to be clear this is not the current version of nix-plugins, it’s an old version. Once we have 2.24 back in we can bump nix-plugins without the pin, and in general I’d like to ensure nix-plugins is always built against whatever nixpkgs thinks of as `nix`. Is there a reason we can’t just keep this as-is? We already have the bump commit to rerevert once 2.24 is ready.

I would like to keep the next pull request that bumps nix small and not have to also bump the whole ecosystem around nix as well. If you want to be updated in lock step with Nix, please make sure you are frequently tracking nixVersions.git and nixVersions.latest and not wait for the nix attribute to bump to fix your plugins. It's too much work otherwise onto the Nix team to keep things building.
