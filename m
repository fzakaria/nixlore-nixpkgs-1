From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: add nvidia_dc_565 drivers
Date: Fri, 13 Dec 2024 12:13:10 +0000
Message-ID: <363367.c2541315950@nixpkgs.nixlore.dev>
In-Reply-To: <363367@nixpkgs.nixlore.dev>
References: <363367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363367#issuecomment-2541315950
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please rebase on `master` and move the formatting to a separate commit.

Done

> In addition I'm not sure its a good idea to add even more variations to the builder when a regular runfile is available.

Right and I agree, this was done in haste without much reflection.. I believe I've addressed your comments. This will still need some more testing, which I intend to do next week.
