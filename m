From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Fri, 15 Mar 2024 19:33:31 +0000
Message-ID: <294824.c2000327674@nixpkgs.nixlore.dev>
In-Reply-To: <294824@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#issuecomment-2000327674
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any trick to compiling the kanidm package? It’s been running for 3 h for me, but still hanging at compiling the tests.

For my future self, `nix-build --cores 8` did the trick. Apparently Linux got stuck with swapping.
