From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.frigate: 5.3.0 -> 5.6.0
Date: Sat, 11 Jan 2025 16:34:47 +0000
Message-ID: <371866.rc1912084814@nixpkgs.nixlore.dev>
In-Reply-To: <371866.patch.a1b81aeaeede@nixpkgs.nixlore.dev>
References: <371866@nixpkgs.nixlore.dev> <371866.patch.a1b81aeaeede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371866#discussion_r1912084814
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
> @@ -3,21 +3,25 @@
> [...]
>    domain = "frigate";
> -  version = "5.4.0";
> +  version = "5.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "blakeblackshear";
>      repo = "frigate-hass-integration";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
