From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-rp2a03: init at 1.1.0
Date: Thu, 08 Jan 2026 20:37:40 +0000
Message-ID: <376535.rc2673818034@nixpkgs.nixlore.dev>
In-Reply-To: <376535.patch.717b6f327ae5@nixpkgs.nixlore.dev>
References: <376535@nixpkgs.nixlore.dev> <376535.patch.717b6f327ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376535#discussion_r2673818034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +      mkdir -p $out/lib/vst
> +      cp -r RP2A03_artefacts/Release/VST/libRP2A03.so $out/lib/vst
> +    ''}
> +
> +    cp -r RP2A03_artefacts/Release/LV2/RP2A03.lv2 $out/lib/lv2
> +    cp -r RP2A03_artefacts/Release/VST3/RP2A03.vst3 $out/lib/vst3
> +
> +    install -Dm755 RP2A03_artefacts/Release/Standalone/RP2A03 $out/bin

```suggestion
    install -Dm555 RP2A03_artefacts/Release/Standalone/RP2A03 $out/bin
```
nix strips those bits anyhow
