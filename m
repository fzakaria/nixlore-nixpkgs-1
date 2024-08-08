From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 10:10:23 +0000
Message-ID: <324911.c2275451196@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2275451196
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW if this was to be rewritten in anything I would suggest Python or Rust in a separate file, rather than templated Bash, as is the increasing tendency in NixOS. However I do not think that needs to block this.

I was thinking, once I figure out if the verification chain is maintained with the slim UKI we use, to upstream this boot builder into Lanzaboote.


Also, no Python. Never again.
