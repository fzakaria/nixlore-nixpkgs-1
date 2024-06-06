From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Thu, 06 Jun 2024 17:10:46 +0000
Message-ID: <317162.rc1629922295@nixpkgs.nixlore.dev>
In-Reply-To: <317162.rc1629367743@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev> <317162.rc1629367743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#discussion_r1629922295
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoppscotch-community-edition/package.nix b/pkgs/by-name/ho/hoppscotch-community-edition/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    '';
> +    homepage = "https://hoppscotch.com";
> +    downloadPage = "https://hoppscotch.com/downloads";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ getpsyched ];
> +    mainProgram = "hoppscotch";
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

Sorry, this is residue from a copy paste from the AppImage version of Hoppscotch. Since this package is built from source, I've removed the attribute.
