From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: replace dead & redirect urls with live ones
Date: Thu, 04 Apr 2024 06:26:49 +0000
Message-ID: <298443.rc1550998458@nixpkgs.nixlore.dev>
In-Reply-To: <298443.patch.ac0b0a3ba550@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev> <298443.patch.ac0b0a3ba550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443#discussion_r1550998458
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
> @@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Word processing program, similar to Microsoft Word";
>      mainProgram = "abiword";
> -    homepage = "https://www.abisource.com/";
> +    homepage = "http://www.nl.abisource.com/";

Neither of those work for me?
