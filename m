From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-voc: init at 1.1.0
Date: Thu, 08 Jan 2026 20:41:01 +0000
Message-ID: <376541.rc2673828644@nixpkgs.nixlore.dev>
In-Reply-To: <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev> <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541#discussion_r2673828644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +      mkdir -p $out/lib/vst
> +      cp -r Voc_artefacts/Release/VST/libVoc.so $out/lib/vst
> +    ''}
> +
> +    cp -r Voc_artefacts/Release/LV2/Voc.lv2 $out/lib/lv2
> +    cp -r Voc_artefacts/Release/VST3/Voc.vst3 $out/lib/vst3
> +
> +    install -Dm755 Voc_artefacts/Release/Standalone/Voc $out/bin

```suggestion
    install -Dm555 Voc_artefacts/Release/Standalone/Voc $out/bin
```
