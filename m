From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 11 Jun 2025 14:55:21 +0000
Message-ID: <412768.c2963161143@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-2963161143
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lib.getExe already codifies using meta.mainProgram for this, so the ship has sailed on that front; meta.mainProgram does already cause rebuilds. We could of course move it out of meta, though.

Arguably, it causes rebuilds in downstream users in situation that warrant it "anyways" (e.g: overrides), I don't think using `meta.mainProgram` in one's own derivation is currently being done?
