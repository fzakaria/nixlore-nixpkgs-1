From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: use drv version for aribcaption configureFlags logic
Date: Sat, 13 Jan 2024 20:30:40 +0000
Message-ID: <280784.c1890761411@nixpkgs.nixlore.dev>
In-Reply-To: <280784@nixpkgs.nixlore.dev>
References: <280784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280784#issuecomment-1890761411
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding patches I see the generic package doing similar things to `withAribcaption`
https://github.com/NixOS/nixpkgs/blob/66afe6cefc3909b0a6a4b78ab47e8908507d4886/pkgs/development/libraries/ffmpeg/generic.nix#L351-L365
The first won't apply to jellyfin now and the second should only apply in future.

Likely need a separate change to just swap all `version` references for `finalAttrs.version` references. (larger rebuild?)
