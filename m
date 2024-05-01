From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: token can't be changed after cluster init
Date: Wed, 01 May 2024 13:28:52 +0000
Message-ID: <308201.c2088465489@nixpkgs.nixlore.dev>
In-Reply-To: <308201@nixpkgs.nixlore.dev>
References: <308201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308201#issuecomment-2088465489
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the token requires resetting the K3s cluster.

To reset cluster, see: https://wiki.nixos.org/wiki/K3s#Upkeep

Data files should persist when service is disabled. A service might be disabled for upkeep, for example. Deleting data files requires administrative intervention.

This issue should be closed when it's documented **changing a token requires resetting cluster**. And how to reset a cluster. (Ideally in README.md and not in NixOS wiki.)
