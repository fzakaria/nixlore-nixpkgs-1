From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Fri, 23 May 2025 17:40:42 +0000
Message-ID: <410179.c2905289732@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2905289732
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussion with @mweinelt on Matrix, eating the rebuilds on both branches.

@adisbladis Sorry about the rush to revert here after no feedback on your PR and weeks of it being merged, especially as you did put it up before the freeze; with the timing of the release and the unexpected post‐freeze breaking change that only surfaced in the past few days it wasn’t viable to wait to hear back from you. I do think that treating `null` as always available is the correct approach, but I’m happy to discuss the change again in depth if you wanted to re‐propose it for 25.11 – I just want to make sure 25.05 goes smoothly in this regard.
