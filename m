From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpful: unbreak
Date: Fri, 03 Nov 2023 04:12:27 +0000
Message-ID: <265012.c1791872691@nixpkgs.nixlore.dev>
In-Reply-To: <265012@nixpkgs.nixlore.dev>
References: <265012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265012#issuecomment-1791872691
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265012` at cfe920cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.fuzzytm
- python310Packages.pyfume
- python310Packages.simpful <https://gist.github.com/natsukium/bbf3cd8405f580850ac434f60f51d144>
- python311Packages.fuzzytm
- python311Packages.pyfume
- python311Packages.simpful <https://gist.github.com/natsukium/e290f399093c3a6f3f9d3f540fb44770>

--------

Result of `nixpkgs-review pr 265012` at af608618 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python310Packages.fuzzytm
- python310Packages.pyfume
- python310Packages.simpful
- python311Packages.fuzzytm
- python311Packages.pyfume
- python311Packages.simpful

--------

Result of `nixpkgs-review pr 265012` at af608618 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.fuzzytm
- python310Packages.pyfume
- python310Packages.simpful <https://gist.github.com/natsukium/740cb6347ee2c3bf4652bad69d730527>
- python311Packages.fuzzytm
- python311Packages.pyfume
- python311Packages.simpful <https://gist.github.com/natsukium/36d86ca102dfdf710db8806f49dcfa47>
