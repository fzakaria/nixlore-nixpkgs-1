From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Octoprint plugins remove un-needed dependencies and update versions
Date: Wed, 10 Jan 2024 21:14:43 +0000
Message-ID: <279977.r1814191038@nixpkgs.nixlore.dev>
In-Reply-To: <279977@nixpkgs.nixlore.dev>
References: <279977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279977#pullrequestreview-1814191038
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@tri-ler Thanks for your controbution. Here are some remarks from my side:

Please follow the commit conventions defined in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
For this PR it's not steight forward but looking at [previous commits](https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/misc/octoprint/plugins.nix) I think the naming should be: `octoprnt.plugins.bedlevelvisualizer: 1.1.0 -> 1.1.1` and `octoprint.plugins.printtimegenius: 2.2.8 -> 2.3.1`. I also suggest to split it into two commit to make it easier understandable.
