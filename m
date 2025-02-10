From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Mon, 10 Feb 2025 09:19:02 +0000
Message-ID: <376129.c2647391421@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#issuecomment-2647391421
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I think waiting for torcheval 0.0.7 on GitHub is the correct move then. (I have, since my work here, come to understand that Nix cannot fix package conflicts in Python).
This version of torcheval uses torchtnt as a dev dependency, which would make this process trivial. The only dependency would be typing extensions.

Alternatively I could package torcheval 0.0.7 from PyPI, but there are no tests there.
https://github.com/pytorch/torcheval/issues/215 has seen no activity, and the repository doesn't seem particularly active.
