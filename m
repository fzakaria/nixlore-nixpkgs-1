From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: init at 6.2.2
Date: Mon, 21 Apr 2025 01:35:21 +0000
Message-ID: <400403.rc2051862834@nixpkgs.nixlore.dev>
In-Reply-To: <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev> <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403#discussion_r2051862834
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  postFixup = ''
> +    patchelf --set-rpath ${lib.makeLibraryPath [ libpulseaudio ]} $out/lib/CortexCommand/libfmod.so*
> +  '';
> +
> +  nativeBuildInputs = [
> +    libgcc

```suggestion
```
This is already included in the `stdenv`.
