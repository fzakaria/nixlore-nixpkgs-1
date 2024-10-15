From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cliphist
Date: Tue, 15 Oct 2024 18:39:19 +0000
Message-ID: <348819.c2414745908@nixpkgs.nixlore.dev>
In-Reply-To: <348819@nixpkgs.nixlore.dev>
References: <348819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348819#issuecomment-2414745908
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this is an issue with upstream sentriz/cliphist#117 (can repro on Arch via podman). This can be fixed by bumping to a newer commit on master.

Yes that's what I was thinking after checking the nix log as well because it doesn't seem to be an issue caused by NixOS directly.
