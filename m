From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-build-core: 0.5.1 -> 0.7.0
Date: Sun, 31 Dec 2023 01:34:17 +0000
Message-ID: <277769.c1872643658@nixpkgs.nixlore.dev>
In-Reply-To: <277769@nixpkgs.nixlore.dev>
References: <277769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277769#issuecomment-1872643658
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we need to add `-W ignore::UserWarning` to `pytestFlagsArray` for python=<3.10.
