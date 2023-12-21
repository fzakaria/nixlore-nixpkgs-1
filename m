From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio.unwrapped: 3.10.7.0 -> 3.10.8.0
Date: Thu, 21 Dec 2023 13:33:20 +0000
Message-ID: <275645.c1866251645@nixpkgs.nixlore.dev>
In-Reply-To: <275645@nixpkgs.nixlore.dev>
References: <275645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275645#issuecomment-1866251645
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275645` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- gnuradio3_9
- gnuradio3_9Packages.grnet
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev

  4 packages built:

- gnuradio
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
