From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: Imperial unit system deprecated, cannot set new option
Date: Tue, 14 Jan 2025 10:28:31 +0000
Message-ID: <373674.c2589548443@nixpkgs.nixlore.dev>
In-Reply-To: <373674@nixpkgs.nixlore.dev>
References: <373674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373674#issuecomment-2589548443
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like all this needs is a tiny change in the assertion, so I'm marking this as a good first issue.

This is the line that needs to be changed:
https://github.com/NixOS/nixpkgs/blob/635e887b48521e912a516625eee7df6cf0eba9c1/nixos/modules/services/home-automation/home-assistant.nix#L276
