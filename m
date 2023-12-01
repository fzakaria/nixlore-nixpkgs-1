From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent, fetchipfs: default to unfree
Date: Fri, 01 Dec 2023 07:15:45 +0000
Message-ID: <271210.c1835586035@nixpkgs.nixlore.dev>
In-Reply-To: <271210@nixpkgs.nixlore.dev>
References: <271210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271210#issuecomment-1835586035
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do have a narrow-purpose Hydra-banning `meta` entry,  `hydraPlatforms = [];`. Should we ask Hydra-maintaining people whether egress traffic is indeed a reason to default to it?

The is-download-good issues also applies to «is it a safe source» in `fetchurl` if you do not know the true upstream download mirrors…

On the other hand, adding the licenses in the tests is an unconditionally useful change, is there a PR with just this separately?
