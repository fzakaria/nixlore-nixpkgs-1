From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: add desktop icon
Date: Tue, 19 Dec 2023 22:12:52 +0000
Message-ID: <275240.rc1431987260@nixpkgs.nixlore.dev>
In-Reply-To: <275240.rc1431892809@nixpkgs.nixlore.dev>
References: <275240@nixpkgs.nixlore.dev> <275240.rc1431892809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275240#discussion_r1431987260
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -47,6 +47,9 @@ stdenv.mkDerivation rec {
>      # Copy archive contents to the outpout directory
>      cp -r ./* $out/opt/
>  
> +    # Copy icon
> +    install -Dm444 data/flutter_assets/assets/images/flowy_logo.svg $out/share/icons/appflowy.svg

I didn't know that, thanks.

For reference: https://specifications.freedesktop.org/icon-theme-spec/latest/ar01s03.html
