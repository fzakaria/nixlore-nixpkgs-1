From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openstack-metadata-fetcher does not decompress gzip compressed user-data
Date: Thu, 16 Nov 2023 11:50:40 +0000
Message-ID: <267872.c1814294004@nixpkgs.nixlore.dev>
In-Reply-To: <267872@nixpkgs.nixlore.dev>
References: <267872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267872#issuecomment-1814294004
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I've been coming at this all wrong. If I expect to work directly with cloud-init, should I set `virtualisation.amazon-init.enable = false;`?

I still feel the fetcher ought to only copy the configuration if it is indeed a valid nix expression.
