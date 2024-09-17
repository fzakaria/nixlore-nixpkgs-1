From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 17 Sep 2024 20:23:28 +0000
Message-ID: <324911.c2356853158@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2356853158
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I notice that the module has gone through `nixfmt`; would you be able to reformat it in a separate commit before your substantive changes so that it’s easier to review exactly what changed, or do you think it has been sufficiently rewritten that comparing against the old state doesn’t even make sense?

I formatted the old version in a separate commit as requested. That said, the diff is still really hard to read because many `options` were moved around and `config` entries were deduplicated/nested, so I'd recommend looking at the full file instead of just the diff.
