From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-autoupdate: init at 1.2.30
Date: Sat, 02 Dec 2023 21:00:42 +0000
Message-ID: <271752.rc1412872994@nixpkgs.nixlore.dev>
In-Reply-To: <271752.patch.55cb8998140b@nixpkgs.nixlore.dev>
References: <271752@nixpkgs.nixlore.dev> <271752.patch.55cb8998140b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271752#discussion_r1412872994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-autoupdate/default.nix b/pkgs/games/minecraft-autoupdate/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  };
> +
> +  fhs = generic { };
> +
> +  run = generic {
> +    name = "minecraft-run";
> +    runScript = writeShellScript "minecraft-run" ''

was useful in debugging missing libraries
