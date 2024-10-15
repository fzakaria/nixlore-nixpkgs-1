From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cliphist
Date: Tue, 15 Oct 2024 18:36:29 +0000
Message-ID: <348819.c2414741056@nixpkgs.nixlore.dev>
In-Reply-To: <348819@nixpkgs.nixlore.dev>
References: <348819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348819#issuecomment-2414741056
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is an issue with upstream sentriz/cliphist#117 (can repro on Arch via podman). This can be fixed by bumping to a newer commit on master.
