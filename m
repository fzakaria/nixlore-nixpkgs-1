From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blis: fix so version
Date: Tue, 14 Nov 2023 04:57:11 +0000
Message-ID: <267360.c1809549858@nixpkgs.nixlore.dev>
In-Reply-To: <267360@nixpkgs.nixlore.dev>
References: <267360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267360#issuecomment-1809549858
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course we could programmatically get the version with `head -n 1 so_version` but I'm not sure how portable that path is compared to the so version itself. For example, the [latest](https://github.com/flame/blis) moved `so_version` to `build/so_version`.
