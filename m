From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.14.3 -> 0.3.14-5
Date: Mon, 31 Mar 2025 16:59:02 +0000
Message-ID: <393911.c2766833402@nixpkgs.nixlore.dev>
In-Reply-To: <393911@nixpkgs.nixlore.dev>
References: <393911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393911#issuecomment-2766833402
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added `update.sh` script along with a couple of changes to package.nix to accommodate it... It works if I trigger it locally, not sure if there's a way to have it run automatically though.

passthru.updateScript will get picked up by the nixpkgs-update bot automatically. https://nixpkgs-update-logs.nix-community.org/

Different ways of triggering: 
- nix-shell maintainers/scripts/update.nix --argstr package
- nix-update -u
