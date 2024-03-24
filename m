From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.18 -> 3.9.19; python310: 3.10.13 -> 3.10.14
Date: Sun, 24 Mar 2024 03:45:24 +0000
Message-ID: <298085.c2016682472@nixpkgs.nixlore.dev>
In-Reply-To: <298085@nixpkgs.nixlore.dev>
References: <298085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298085#issuecomment-2016682472
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.cffi` fails with Segmentation fault on my x86_64-darwin machine.
@ofborg build python310Packages.cffi
