From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 09 Oct 2024 22:33:09 +0000
Message-ID: <340722.r2358440641@nixpkgs.nixlore.dev>
In-Reply-To: <340722@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#pullrequestreview-2358440641
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a really good idea. I'd really like to see the finding of the top-level from the commandline to be generic before merging.
