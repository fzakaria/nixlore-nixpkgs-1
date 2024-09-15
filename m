From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4169 -> 4180, sublime4-dev: 4175 -> 4178
Date: Sun, 15 Sep 2024 12:15:59 +0000
Message-ID: <342020.c2351567167@nixpkgs.nixlore.dev>
In-Reply-To: <342020@nixpkgs.nixlore.dev>
References: <342020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342020#issuecomment-2351567167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Latest versions determined from [sublimetext.com](https://sublimetext.com). Weirdly the dev version is behind the mainline release, but it was the latest version that they had here ([sublimetext.com/dev](https://www.sublimetext.com/dev)) at the time of PRing.

That is normal. both branches use the same counter and stable is released after dev is confirmed to work.

> but on current version /bin has the same files. Probably I should specify binary in `nix run`, but I don't know how

That’s what `meta.mainProgram` is for.
