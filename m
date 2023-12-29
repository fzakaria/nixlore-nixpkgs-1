From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monitorcontrol: init at 3.1.0
Date: Fri, 29 Dec 2023 10:11:07 +0000
Message-ID: <277472.rc1438131566@nixpkgs.nixlore.dev>
In-Reply-To: <277472.patch.a3ec62e683c5@nixpkgs.nixlore.dev>
References: <277472@nixpkgs.nixlore.dev> <277472.patch.a3ec62e683c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277472#discussion_r1438131566
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monitorcontrol/default.nix b/pkgs/development/python-modules/monitorcontrol/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pyudev
> +    voluptuous

```suggestion
```
`voluptuous` is a test dependency, isn't it?
