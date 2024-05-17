From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Fri, 17 May 2024 19:12:12 +0000
Message-ID: <263375.rc1605445214@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1605399187@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1605399187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1605445214
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -251,6 +251,7 @@
>    ./programs/pantheon-tweaks.nix
>    ./programs/partition-manager.nix
>    ./programs/plotinus.nix
> +  ./programs/pqos-wrapper.nix

Why? You're aware that this is just literally the name of the program/project, right? https://gitlab.com/sosy-lab/software/pqos-wrapper
