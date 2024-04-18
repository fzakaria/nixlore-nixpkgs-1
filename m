From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RimSort
Date: Thu, 18 Apr 2024 01:54:33 +0000
Message-ID: <304832.c2062851873@nixpkgs.nixlore.dev>
In-Reply-To: <304832@nixpkgs.nixlore.dev>
References: <304832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304832#issuecomment-2062851873
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @nyabinary , made some progress on this today. thing is I have no idea what rimworld is so you'll have to help me determine what breaks.

Right now the app builds and the gui pops up... but does it do ~~anything~~ what it's supposed to? probably not

My draft pr is here: https://github.com/NixOS/nixpkgs/pull/304943

You should be able to run it in its current state with `nix run github:vinnymeller/nixpkgs\?ref=init-rimsort#rimsort `
