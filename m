From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slade, sladeUnstable: Fix and update
Date: Sun, 08 Dec 2024 16:14:44 +0000
Message-ID: <322061.rc1874941262@nixpkgs.nixlore.dev>
In-Reply-To: <322061.patch.ceceb20f1f8a@nixpkgs.nixlore.dev>
References: <322061@nixpkgs.nixlore.dev> <322061.patch.ceceb20f1f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061#discussion_r1874941262
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/slade/default.nix b/pkgs/games/doom-ports/slade/default.nix
> @@ -71,7 +65,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Doom editor";
>      homepage = "http://slade.mancubus.net/";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl2Only;

```suggestion
    license = licenses.gpl2Plus;
```
See e.g. https://github.com/sirjuddington/SLADE/blob/master/src/TextEditor/Lexer.cpp#L14

Unless I missed something else in the repository.
