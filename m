From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openstack-metadata-fetcher does not decompress gzip compressed user-data
Date: Thu, 16 Nov 2023 11:28:10 +0000
Message-ID: <267872.c1814261571@nixpkgs.nixlore.dev>
In-Reply-To: <267872@nixpkgs.nixlore.dev>
References: <267872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267872#issuecomment-1814261571
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the problem you're having, I'm not sure what the best answer would be. Should we always consider the userdata to be a Nix expression as part of the contract offered by a NixOS AMI?
