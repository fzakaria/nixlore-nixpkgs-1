From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Wed, 03 Sep 2025 17:09:16 +0000
Message-ID: <396595.c3250081824@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-3250081824
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@np I could really use a review that tells me wether what I'm doing here is actually the right way to approach this.

I *think* that the way the code is structured, may be to facilitate easily sharing the data structure with different nixpkgs instances, but this is not documented anywhere (as far as I could gather).

If you could help with that, that would tremendously help getting this moving forward for me.
