From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Wed, 09 Oct 2024 20:45:01 +0000
Message-ID: <346463.rc1794202697@nixpkgs.nixlore.dev>
In-Reply-To: <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1794202697
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    SDL2
> +    xorg.libX11
> +    xorg.libXi
> +    xorg.libXcursor
> +    xorg.libXfixes
> +    libGL
> +    dbus.lib
> +    libcap.lib

The lib output is chosen automatically.

```suggestion
    dbus
    libcap
```
