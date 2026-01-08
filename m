From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socalabs-papu: init at 1.2.0
Date: Thu, 08 Jan 2026 20:42:21 +0000
Message-ID: <376524.rc2673832588@nixpkgs.nixlore.dev>
In-Reply-To: <376524.patch.1cd83581ef8d@nixpkgs.nixlore.dev>
References: <376524@nixpkgs.nixlore.dev> <376524.patch.1cd83581ef8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376524#discussion_r2673832588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +      mkdir -p $out/lib/vst
> +      cp -r PAPU_artefacts/Release/VST/libPAPU.so $out/lib/vst
> +    ''}
> +
> +    cp -r PAPU_artefacts/Release/LV2/PAPU.lv2 $out/lib/lv2
> +    cp -r PAPU_artefacts/Release/VST3/PAPU.vst3 $out/lib/vst3
> +
> +    install -Dm755 PAPU_artefacts/Release/Standalone/PAPU $out/bin

```suggestion
    install -Dm555 PAPU_artefacts/Release/Standalone/PAPU $out/bin
```
