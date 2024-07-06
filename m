From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 18:34:50 +0000
Message-ID: <325074.c2211845820@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211845820
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was just asking in Matrix earlier because it was completely unclear to me whether you’re meant to explicitly set `passthru.updateScript` on every “normal” package or if @r-ryantm etc. would work regardless and it’s just pointless noise.

As far as I remember, ryanbot can work automagically on the easiest packages.

However, ryanbot also honors an updateScript explicitly set. It is useful for some harder cases like multi-source packages.

> So I’d support either this default or much better documentation about things you *should* include in your package. 

Updater scripts should never be a hard requirement.
