From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polypane: init at 25.0.1
Date: Sun, 13 Jul 2025 23:44:20 +0000
Message-ID: <424933.rc2203630424@nixpkgs.nixlore.dev>
In-Reply-To: <424933.patch.74fc31122713@nixpkgs.nixlore.dev>
References: <424933@nixpkgs.nixlore.dev> <424933.patch.74fc31122713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424933#discussion_r2203630424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polypane/package.nix b/pkgs/by-name/po/polypane/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +    install -m 444 -D ${appimageContents}/${pname}.png \
> +      $out/share/icons/hicolor/512x512/apps/${pname}.png
> +  '';
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/issues/208242
