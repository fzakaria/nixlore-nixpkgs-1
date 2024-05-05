From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix local dependencies; help needed to add rquickshare
Date: Sun, 05 May 2024 03:30:45 +0000
Message-ID: <307840.c2094567391@nixpkgs.nixlore.dev>
In-Reply-To: <307840@nixpkgs.nixlore.dev>
References: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840#issuecomment-2094567391
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized..is there a reason you're using the yarn tooling? The project uses pnpm, which there is currently no tooling for. In that case, you should probably try to use the normal npm tooling.
