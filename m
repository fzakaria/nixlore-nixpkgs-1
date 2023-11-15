From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Wed, 15 Nov 2023 01:55:34 +0000
Message-ID: <267033.c1811677532@nixpkgs.nixlore.dev>
In-Reply-To: <267033@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#issuecomment-1811677532
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had to add `-Wno-unneeded-internal-declaration`, but it built successfully on aarch64-darwin.
