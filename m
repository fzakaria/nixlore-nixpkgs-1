From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Wed, 08 May 2024 18:01:28 +0000
Message-ID: <310156.rc1594435525@nixpkgs.nixlore.dev>
In-Reply-To: <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594435525
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs = [
> +    temurin-jre-bin
> +  ];
> +
> +  dontPatch = true;
> +  dontBuild = true;
> +  dontConfigure = true;
> +  dontPatchELF = true;

You are not using autoPatchelfHook， don't need set `dontPatchELF`
