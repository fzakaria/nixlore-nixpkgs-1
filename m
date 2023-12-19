From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: add desktop icon
Date: Tue, 19 Dec 2023 22:16:29 +0000
Message-ID: <275240.rc1431989715@nixpkgs.nixlore.dev>
In-Reply-To: <275240.patch.ba20f7d5876d@nixpkgs.nixlore.dev>
References: <275240@nixpkgs.nixlore.dev> <275240.patch.ba20f7d5876d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275240#discussion_r1431989715
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      # Copy archive contents to the outpout directory
>      cp -r ./* $out/opt/
>  
> +    # Copy icon
> +    install -Dm444 data/flutter_assets/assets/images/flowy_logo.svg $out/share/pixmaps/appflowy.svg
> +    install -Dm444 data/flutter_assets/assets/images/flowy_logo.svg $out/share/icons/hicolor/scalable/apps/appflowy.svg

Sorry, I should have specified that was an alternative. You should only need one of these 😅
