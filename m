From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage(math): cannot install optional packages
Date: Thu, 25 Jan 2024 10:40:40 +0000
Message-ID: <283620.c1909882571@nixpkgs.nixlore.dev>
In-Reply-To: <283620@nixpkgs.nixlore.dev>
References: <283620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283620#issuecomment-1909882571
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed `sage -i` is a "Sage the distribution" command and it is not supposed to work with a Nix-installed Sage. The dependencies should be automatically picked up if you have optional packages in your environment. It would indeed be nice to have a way to add dependencies to the sage environment without adding them to the user environment, but (at least for packages which work by being added to the user environment) it is fairly low priority at the moment.
