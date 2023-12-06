From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.slack-sdk: 3.26.0 -> 3.26.1
Date: Wed, 06 Dec 2023 12:52:14 +0000
Message-ID: <272423.c1842813589@nixpkgs.nixlore.dev>
In-Reply-To: <272423@nixpkgs.nixlore.dev>
References: <272423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272423#issuecomment-1842813589
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272423` at ed6062b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- ntfy
- python310Packages.slack-bolt
- python310Packages.slack-sdk
- python311Packages.slack-bolt
- python311Packages.slack-sdk

--------

It seems that the local network was not working well.

Result of `nixpkgs-review pr 272423` at ed6062b5 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- ntfy
- python310Packages.slack-bolt
- python310Packages.slack-sdk <https://gist.github.com/natsukium/f0e78eae466013c0f0f1988c60a5f8ad>
- python311Packages.slack-bolt
- python311Packages.slack-sdk <https://gist.github.com/natsukium/dcc49eddfc3dff049ae426d233166014>
