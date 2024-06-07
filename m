From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig4: 4.0.2 -> 4.2.1
Date: Fri, 07 Jun 2024 07:30:44 +0000
Message-ID: <277049.c2154259246@nixpkgs.nixlore.dev>
In-Reply-To: <277049@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049#issuecomment-2154259246
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't worry about packages that are already broken on hydra, like kicad, txtai and pytorch-metric-learning. You can check so by inserting the attribute path into urls like

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.kicad-unstable.x86_64-linux

For new breakages you need to determine whether the failure is due to flakyness/impurity or due to the change in swig4

I'm running nixpkgs-review on x86_64-linux now
