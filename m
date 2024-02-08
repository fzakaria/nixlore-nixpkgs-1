From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Thu, 08 Feb 2024 15:18:08 +0000
Message-ID: <284814.c1934344274@nixpkgs.nixlore.dev>
In-Reply-To: <284814@nixpkgs.nixlore.dev>
References: <284814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814#issuecomment-1934344274
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunate for me... but this PR breaks my workflow :disappointed:

the `systemd` hardening in this module just doesn't work for my usage and there isn't an easy way to undo it with this PR
currently [this](https://github.com/aanderse/nix/blob/main/nixos/modules/github-runner/default.nix) is what i'm doing... though what i would really love is a way to simply strip out the `systemd` hardening in this module and then i wouldn't need to resort to the hacks i use in the link provided

@veehaitch given the direction this PR is taking the module is there anything you can recommend for me? :bowing_man:
