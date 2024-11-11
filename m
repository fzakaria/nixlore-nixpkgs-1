From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mighty-mike: init at 3.0.2-unstable
Date: Mon, 11 Nov 2024 14:14:21 +0000
Message-ID: <355139.rc1836735509@nixpkgs.nixlore.dev>
In-Reply-To: <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
References: <355139@nixpkgs.nixlore.dev> <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355139#discussion_r1836735509
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      This is Pangea Software's Mighty Mike updated to run on modern systems.
> +      Set in a toy store, this top-down action game is a staple of 90's Macintosh games.
> +      It was initially published in 1995 under the name Power Pete.
> +    '';
> +    homepage = "https://jorio.itch.io/mightymike";
> +    license = licenses.cc-by-sa-40;
> +    mainProgram = "MightyMike";
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "Port of Mighty Mike, a 1995 Macintosh game by Pangea Software, for modern operating systems";
    longDescription = ''
      This is Pangea Software's Mighty Mike updated to run on modern systems.
      Set in a toy store, this top-down action game is a staple of 90's Macintosh games.
      It was initially published in 1995 under the name Power Pete.
    '';
    homepage = "https://jorio.itch.io/mightymike";
    license = lib.licenses.cc-by-sa-40;
    mainProgram = "MightyMike";
    platforms = lib.platforms.linux;
```
