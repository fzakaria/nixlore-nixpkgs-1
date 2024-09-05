From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Compress squashfs with zstd 19
Date: Thu, 05 Sep 2024 14:43:56 +0000
Message-ID: <338652.c2331886715@nixpkgs.nixlore.dev>
In-Reply-To: <338652@nixpkgs.nixlore.dev>
References: <338652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338652#issuecomment-2331886715
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's really cool! I was investigating the exact same issue literally yesterday (and even lost some time on the fact that I thought I was already using zstd currently because that's what the code said on GitHub, so I couldn't figure out why `copy from local` was so slow, but actually the rev I was building from was from just before this PR reached it ^^')
I can confirm that I see ~x10 installation time improvement, which is really a big deal.
My install was otherwise significantly slower when "copying from local" than when downloading from nixpkgs.
