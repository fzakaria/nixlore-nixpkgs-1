From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.shimmy: init at 1.3.0, python311Packages.dm-control: init at 1.0.19, python311Packages.noxe-xunitmp: init at 0.4.1
Date: Wed, 08 May 2024 00:34:08 +0000
Message-ID: <309980.rc1593242639@nixpkgs.nixlore.dev>
In-Reply-To: <309980.patch.7a77fae61986@nixpkgs.nixlore.dev>
References: <309980@nixpkgs.nixlore.dev> <309980.patch.7a77fae61986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309980#discussion_r1593242639
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shimmy/default.nix b/pkgs/development/python-modules/shimmy/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An API conversion tool for popular external reinforcement learning environments";
> +    homepage = "https://github.com/Farama-Foundation/Shimmy";
> +    changelog = "https://github.com/Farama-Foundation/Shimmy/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ GaetanLepage ];

```suggestion
  meta = {
    changelog = "https://github.com/Farama-Foundation/Shimmy/releases/tag/v${version}";
    description = "An API conversion tool for popular external reinforcement learning environments";
    homepage = "https://github.com/Farama-Foundation/Shimmy";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ GaetanLepage ];
```
