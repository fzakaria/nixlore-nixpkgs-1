From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e3-core: init at 22.3.1
Date: Thu, 16 Nov 2023 15:32:30 +0000
Message-ID: <267758.rc1395913231@nixpkgs.nixlore.dev>
In-Reply-To: <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
References: <267758@nixpkgs.nixlore.dev> <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267758#discussion_r1395913231
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    psutil distro
> +  ];
> +
> +  buildInputs = [
> +    tomlkit typeguard pytest pytest-socket httpretty mock coverage
> +  ];
> +
> +  meta = with lib; {

Please add a `mainProgram` to the `meta` section
```
[nix-shell:~/.cache/nixpkgs-review/pr-267758]$ ./results/python311Packages.e3-core/bin/
e3                   e3-sandbox           .e3-sandbox-wrapped  .e3-wrapped
```
