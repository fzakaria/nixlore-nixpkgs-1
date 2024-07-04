From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: hardcode paths for additional tools
Date: Thu, 04 Jul 2024 10:41:00 +0000
Message-ID: <324357.rc1665517246@nixpkgs.nixlore.dev>
In-Reply-To: <324357.patch.6f6193e31163@nixpkgs.nixlore.dev>
References: <324357@nixpkgs.nixlore.dev> <324357.patch.6f6193e31163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324357#discussion_r1665517246
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/kinfocenter/default.nix b/pkgs/kde/plasma/kinfocenter/default.nix
> @@ -1,30 +1,64 @@
> [...]
> +    aha = lib.getExe aha;
> +    clinfo = lib.getExe clinfo;
> +    dmidecode = lib.getExe' dmidecode "dmidecode";
> +    eglinfo = lib.getExe' glxinfo "eglinfo";
> +    glxinfo = lib.getExe' glxinfo "glxinfo";
> +    ip = lib.getExe' iproute2 "ip";
> +    lsblk = lib.getExe' util-linux "lsblk";
> +    lspci = lib.getExe' pciutils "pciutils";

That looks wrong
