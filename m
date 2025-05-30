From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/siproxd: drop
Date: Fri, 30 May 2025 05:46:36 +0000
Message-ID: <412254.r2880237849@nixpkgs.nixlore.dev>
In-Reply-To: <412254@nixpkgs.nixlore.dev>
References: <412254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412254#pullrequestreview-2880237849
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for following up on the removal.
Please split the `pkgs` alias fix and the module removal into two commits: one that `drop`s the `nixos/siproxd` module, and another that corrects the alias message.
