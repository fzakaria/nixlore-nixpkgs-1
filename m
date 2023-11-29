From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.pydantic: 1.10.12 -> 2.3.0
Date: Wed, 29 Nov 2023 06:30:28 +0000
Message-ID: <269633.c1831297167@nixpkgs.nixlore.dev>
In-Reply-To: <269633@nixpkgs.nixlore.dev>
References: <269633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269633#issuecomment-1831297167
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Since aionotion and aiopurpleair are the packages whose main consumer is home-assistant, I have reverted the update. I applied a patch for v1 and v2 support instead.
frigate should be able to build now. (Unfortunately, we need to rebuild tensorflow.😟)
