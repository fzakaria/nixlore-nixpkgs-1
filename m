From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 27 Dec 2023 14:51:00 +0000
Message-ID: <271342.rc1437088462@nixpkgs.nixlore.dev>
In-Reply-To: <271342@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437088462
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix b/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make clean
> +    rm src/ryzen_monitor
> +    make
> +    runHook postBuild

```suggestion
    runHook preBuild

    make clean
    rm src/ryzen_monitor
    make

    runHook postBuild
```
