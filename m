From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Thu, 12 Dec 2024 11:22:06 +0000
Message-ID: <359145.c2538611000@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2538611000
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running on another machine, that same commit builds normally. Both machines are `x86_64-linux` and both are building locally. There are many differences between the two machines, but maybe the most significant one here is that one machine has an ext4 partition holding the Nix store while the other uses ZFS.
