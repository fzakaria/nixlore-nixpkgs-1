From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waywall: init at 0-unstable-2025-02-07
Date: Sat, 08 Feb 2025 12:03:26 +0000
Message-ID: <380318.rc1947696188@nixpkgs.nixlore.dev>
In-Reply-To: <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
References: <380318@nixpkgs.nixlore.dev> <380318.patch.6d3b92dbaca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380318#discussion_r1947696188
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    longDescription = ''
> +      Waywall is a Wayland compositor that provides various convenient
> +      features (key rebinding, Ninjabrain Bot support, etc) for Minecraft
> +      speedrunning. It is designed to be nested within an existing Wayland
> +      session and is intended as a successor to resetti.
> +    '';
> +    homepage = "https://tesselslate.github.io/waywall/";
> +    license = licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
https://github.com/tesselslate/waywall#license
