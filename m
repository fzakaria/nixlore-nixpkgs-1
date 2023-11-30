From: "Lukas-Heiligenbrunner" <Lukas-Heiligenbrunner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Thu, 30 Nov 2023 11:10:41 +0000
Message-ID: <270250.rc1410518117@nixpkgs.nixlore.dev>
In-Reply-To: <270250.rc1410489203@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.rc1410489203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1410518117
X-GitHub-Login: Lukas-Heiligenbrunner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    owner = "nokyan";
> +    repo = "resources";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs.src);

Yes, it seems that you are right.  When I've changed the hash it didn't build again. 
Its weird because it have seemed to work fine when I've tested it before...
I'm still not completely familiar with the nix syntax, sorry for that^^
