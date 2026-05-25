From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Mon, 25 May 2026 11:29:53 +0000
Message-ID: <388679.c4533894594@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#issuecomment-4533894594
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly feel like the derivation should be suffixed with `-bin` akin to other upstream binaries that aren't built on Hydra infrastructure. E.g. `librewolf-bin(-unwrapped)` and `proton-ge-bin` are the two that first come to mind.

This will allow parallel packages in the future that don't ship precompiled binaries but allow customization, like it is now with `librewolf` and `librewolf-bin`.
