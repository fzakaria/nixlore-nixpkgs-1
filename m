From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: 500: Internal Error caused by RuntimeError: Could not determine home directory
Date: Sat, 29 Aug 2026 15:33:20 +0000
Message-ID: <411914.c5463277223@nixpkgs.nixlore.dev>
In-Reply-To: <411914@nixpkgs.nixlore.dev>
References: <411914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411914#issuecomment-5463277223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by some configuration differences, we just set HOME to cfg.stateDir. Would have appreciated if someone would have proactively opened a PR for that already.



https://github.com/NixOS/nixpkgs/pull/557729
