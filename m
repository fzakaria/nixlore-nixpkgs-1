From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snagboot: 1.2 -> 1.3
Date: Tue, 27 Feb 2024 02:23:01 +0000
Message-ID: <291575.r1902395783@nixpkgs.nixlore.dev>
In-Reply-To: <291575@nixpkgs.nixlore.dev>
References: <291575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291575#pullrequestreview-1902395783
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to drop `hid` from `propagatedBuildInputs`.
https://github.com/bootlin/snagboot/commit/bb767fee227030bcd7a1a6bd901e4329d01121a1
