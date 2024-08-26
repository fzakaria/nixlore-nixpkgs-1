From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Mon, 26 Aug 2024 08:28:55 +0000
Message-ID: <334674.rc1730891127@nixpkgs.nixlore.dev>
In-Reply-To: <334674.rc1730336118@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.rc1730336118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1730891127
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

But why aren't there any PRs for the existing updates triggered?
