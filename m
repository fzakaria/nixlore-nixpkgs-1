From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.garmin_connect: 0.2.22 -> 0.2.30
Date: Sat, 08 Feb 2025 20:17:49 +0000
Message-ID: <377725.rc1947940961@nixpkgs.nixlore.dev>
In-Reply-To: <377725.patch.5fbc5589c075@nixpkgs.nixlore.dev>
References: <377725@nixpkgs.nixlore.dev> <377725.patch.5fbc5589c075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377725#discussion_r1947940961
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
> @@ -6,16 +6,16 @@
> [...]
>  }:
>  
> -buildHomeAssistantComponent {
> +buildHomeAssistantComponent rec {
>    owner = "cyberjunky";
>    domain = "garmin_connect";
> -  version = "0.2.22";
> +  version = "0.2.29";

```suggestion
  version = "0.2.30";
```
