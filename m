From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Mon, 09 Dec 2024 16:38:01 +0000
Message-ID: <360835.rc1876310530@nixpkgs.nixlore.dev>
In-Reply-To: <360835.patch.54e768e5aee8@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.patch.54e768e5aee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1876310530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix b/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "huawei_solar";
> +    rev = version;
> +    hash = "sha256-NQusnrXZOmRVVcX6a/GvwOeW62MrkypTG01+y+L6Ihs=";
> +  };
> +
> +  patchPhase = ''
> +    mkdir -p custom_components/huawei_solar && \
> +    find . -mindepth 1 -maxdepth 1 -not -name custom_components -exec mv -t custom_components/huawei_solar {} +'';

```suggestion
    find . -mindepth 1 -maxdepth 1 -not -name custom_components -exec mv -t custom_components/huawei_solar {} +
  '';
```
