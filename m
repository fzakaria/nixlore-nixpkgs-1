From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Tue, 20 May 2025 18:25:37 +0000
Message-ID: <404789.c2895420337@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789#issuecomment-2895420337
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like even with `--transfer-mode=bastion`, it tries to ssh directly to the target host to switch the configuration?
> 
> ```
> debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.lirboraz/ssh-%n', '-o', 'ControlPersist=60', 'root@target', '--', 'nix-env', '-p', '/nix/var/nix/profiles/system', '--set', '/nix/store/90cvvsniaf1kq1rjz569iaa4mynx5fc3-nixos-system-target-24.11.20250517.9b5ac7a'], kwargs={}, extra_env=None
> ```

Yes, what would you expect?
