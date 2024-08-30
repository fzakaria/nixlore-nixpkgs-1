From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Fri, 30 Aug 2024 19:33:15 +0000
Message-ID: <337953.c2322213998@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#issuecomment-2322213998
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're sooooo close to being done. 

While you're here, please squash your commits (@natsukium will ask you to do the same thing). The standard is one complete commit per update. Run an interactive rebase on your branch and "squash" the commits together. When done, use `git push --force-with-lease` to update. See [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests)
