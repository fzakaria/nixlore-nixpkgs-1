From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Tue, 24 Sep 2024 21:44:39 +0000
Message-ID: <340054.c2372443829@nixpkgs.nixlore.dev>
In-Reply-To: <340054@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#issuecomment-2372443829
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for updating the module and the work on headscale itself!

I believe [this change](https://github.com/Erethon/nixpkgs/commit/f209faf135dd4ac7683cda132c6a3d5ad7b55c5d) is needed, otherwise every user has to manually set `derp.server.private_key_path` if they enable `derp`. Other than that, I'm testing this PR and seems to work fine with my small 4 node tailnet.
