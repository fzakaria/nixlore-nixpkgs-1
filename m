From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: hardcode paths for additional tools
Date: Thu, 04 Jul 2024 11:30:55 +0000
Message-ID: <324357.rc1665574846@nixpkgs.nixlore.dev>
In-Reply-To: <324357.rc1665517684@nixpkgs.nixlore.dev>
References: <324357@nixpkgs.nixlore.dev> <324357.rc1665517684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324357#discussion_r1665574846
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/kinfocenter/default.nix b/pkgs/kde/plasma/kinfocenter/default.nix
> @@ -1,30 +1,64 @@
> [...]
> +  xdpyinfo,
>  }:
> +let
> +  tools = {
> +    aha = lib.getExe aha;
> +    clinfo = lib.getExe clinfo;
> +    dmidecode = lib.getExe' dmidecode "dmidecode";
> +    eglinfo = lib.getExe' glxinfo "eglinfo";

And glxinfo/eglinfo are horribly outdated.
