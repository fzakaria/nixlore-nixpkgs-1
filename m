From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Wed, 25 Sep 2024 20:26:59 +0000
Message-ID: <334674.rc1775952660@nixpkgs.nixlore.dev>
In-Reply-To: <334674.rc1730336118@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.rc1730336118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1775952660
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -92,12 +94,14 @@ buildPythonApplication rec {
>    # Gets a segmentation fault after the widgets test
>    doCheck = false;
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };
> +

Hey, any update on this? Should we create an issue to keep track of it? ✌🏻
