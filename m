From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdt: init at 0.8.1
Date: Thu, 30 May 2024 18:15:40 +0000
Message-ID: <315942.rc1621236452@nixpkgs.nixlore.dev>
In-Reply-To: <315942.rc1621225602@nixpkgs.nixlore.dev>
References: <315942@nixpkgs.nixlore.dev> <315942.rc1621225602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315942#discussion_r1621236452
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdt/package.nix b/pkgs/by-name/md/mdt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "henriklovhaug";
> +    repo = "md-tui";
> +    rev = "v${version}";
> +    hash = "sha256-R6HTdNoPMlfC644AhGFfCLPojm3O2DXpmtSy1S9MCz4=";
> +  };
> +
> +  cargoHash = "sha256-GgwC25mrEePAT5PlNypyPo5qy9mC+lxVwOG1YozAicw=";
> +

i can't test this, are you sure that it'll work?
