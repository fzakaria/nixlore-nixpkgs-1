From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Home Assistant Custom Component Errata
Date: Mon, 04 Dec 2023 21:25:35 +0000
Message-ID: <269940.rc1414520046@nixpkgs.nixlore.dev>
In-Reply-To: <269940.patch.01616e5331d2@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev> <269940.patch.01616e5331d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940#discussion_r1414520046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
> @@ -2,5 +2,5 @@
>  }:
>  
>  {
> -  prometheus-sensor = callPackage ./prometheus-sensor {};
> +  "mweinelt/prometheus_sensor" = callPackage ./mweinelt/prometheus_sensor {};

```suggestion
  "mweinelt/prometheus_sensor" = callPackage ./mweinelt-prometheus_sensor {};
```
I don't think we need nested directories here
