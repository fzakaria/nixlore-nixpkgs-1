From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: keep the `utillinux` alias until `node2nix` is phased out
Date: Sun, 20 Oct 2024 07:23:38 +0000
Message-ID: <349783.c2424694585@nixpkgs.nixlore.dev>
In-Reply-To: <349783@nixpkgs.nixlore.dev>
References: <349783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349783#issuecomment-2424694585
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I've amended this PR to revert the alias removal until `node2nix` is phased out.

I have also submitted https://github.com/svanderburg/node2nix/pull/336 so that `node2nix` can get fixed until it is phased out to prevent problems if people keep using it while the alias has been converted to a `throw` again in the future.
