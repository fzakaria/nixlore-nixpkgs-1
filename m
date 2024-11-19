From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: init at 2.6.30
Date: Tue, 19 Nov 2024 22:26:19 +0000
Message-ID: <353724.rc1849132839@nixpkgs.nixlore.dev>
In-Reply-To: <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
References: <353724@nixpkgs.nixlore.dev> <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353724#discussion_r1849132839
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = {
> +    description = "Platform for building, testing, and documenting APIs";
> +    homepage = "https://apidog.com/";
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    mainProgram = pname;

could it make sense to have the `pname` reference hard-coded instead? this would allow altering that without just having everything break right away.
