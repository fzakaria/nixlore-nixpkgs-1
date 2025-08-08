From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdwire: init at 0.2.3-unstable-2025-04-24
Date: Fri, 08 Aug 2025 06:45:31 +0000
Message-ID: <401393.rc2262080743@nixpkgs.nixlore.dev>
In-Reply-To: <401393.patch.be3a43fea509@nixpkgs.nixlore.dev>
References: <401393@nixpkgs.nixlore.dev> <401393.patch.be3a43fea509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401393#discussion_r2262080743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdwire/package.nix b/pkgs/by-name/sd/sdwire/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "CLI for Badgerd SDWire Devices";
> +    mainProgram = "sdwire";
> +    homepage = "https://github.com/Badger-Embedded/sdwire-cli";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ talhaHavadar ];
> +  };

```suggestion
  meta = {
    description = "CLI for Badgerd SDWire Devices";
    mainProgram = "sdwire";
    homepage = "https://github.com/Badger-Embedded/sdwire-cli";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ talhaHavadar ];
  };
```
