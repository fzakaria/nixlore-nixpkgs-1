From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: Cannot define a netdev (or network, etc) across multiple NixOS modules
Date: Tue, 11 Feb 2025 19:10:05 +0000
Message-ID: <375960.c2651825980@nixpkgs.nixlore.dev>
In-Reply-To: <375960@nixpkgs.nixlore.dev>
References: <375960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375960#issuecomment-2651825980
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since there are no maintainers on the systemd team

There's a github team fwiw.
cc @NixOS/systemd 

Given that this module predates freeform submodules, I'm wondering if we actually want to use that. I.e. each section is a submodule with required options defined instead of `assertHasField`. We can probably keep the checks for everything else, I wouldn't bother adding options for every switch in here.

If somebody wants to pick this up - feel free. I may get to it eventually, but this will take time.
