From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-channel: fix subscribing to default channel
Date: Wed, 01 Nov 2023 14:40:15 +0000
Message-ID: <264608.c1789077156@nixpkgs.nixlore.dev>
In-Reply-To: <264608@nixpkgs.nixlore.dev>
References: <264608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264608#issuecomment-1789077156
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant Thank you; that solved the problem.

Apologies for asking here instead of on Discourse. I thought since this was a known issue, it would be helpful to others to have the full fix documented here. But now that I know the solution was `nix-channel --update`, I realise that Discourse was the best place to ask.
