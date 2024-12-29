From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Sun, 29 Dec 2024 18:13:09 +0000
Message-ID: <368980.rc1899173157@nixpkgs.nixlore.dev>
In-Reply-To: <368980.rc1899056924@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.rc1899056924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1899173157
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  vendorHash = "sha256-vmA3jvxOLRYj5BmvWMhSEnCTEoe8BLm8lpm2kruIEv4=";
> +
> +  meta = {
> +    description = "A CLI tool for managing mods for the game Satisfactory ";
> +    homepage = "https://github.com/satisfactorymodding/ficsit-cli";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [

Set it. It will build and function on arm, but the game nor the server will, so I set it to x86_64 only.
