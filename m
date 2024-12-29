From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Sun, 29 Dec 2024 18:41:56 +0000
Message-ID: <368980.rc1899176666@nixpkgs.nixlore.dev>
In-Reply-To: <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1899176666
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  vendorHash = "sha256-vmA3jvxOLRYj5BmvWMhSEnCTEoe8BLm8lpm2kruIEv4=";
> +
> +  meta = {
> +    description = "CLI tool for managing mods for the game Satisfactory ";
> +    homepage = "https://github.com/satisfactorymodding/ficsit-cli";
> +    license = lib.licenses.gpl3Only;
> +    platforms = [ "x86_64-linux" ];

The CLI is designed to work on any platform, as it has remote configuration capabilities. So it should be left empty.
