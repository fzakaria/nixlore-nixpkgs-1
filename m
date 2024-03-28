From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Thu, 28 Mar 2024 17:24:22 +0000
Message-ID: <292115.c2025742790@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-2025742790
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the lack of activity last week. I've rebased to the current `master` and have also adopted the style of `inherit`ing functions from `lib` in the `let ... in` at the top according to #299299. I think I'll just remove the examples I can't get to work / verify (Celluloid default volume and virtual-items). They can be added again later if/when somebody gets them to work. I'll add a short note about the dotted attribute names and how to write them in nix expressions to the description and then this should be good to go.
