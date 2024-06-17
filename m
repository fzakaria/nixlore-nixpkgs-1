From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Mon, 17 Jun 2024 20:50:11 +0000
Message-ID: <320599.rc1643416087@nixpkgs.nixlore.dev>
In-Reply-To: <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1643416087
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuscenes-devkit/default.nix b/pkgs/development/python-modules/nuscenes-devkit/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    parameterized
> +  ];
> +
> +  meta = {
> +    description = "The devkit of the nuScenes dataset";
> +    homepage = "https://github.com/nutonomy/nuscenes-devkit";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ SomeoneSerge  ];

```suggestion
    maintainers = with lib.maintainers; [ SomeoneSerge ];
```
