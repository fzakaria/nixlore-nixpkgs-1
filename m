From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsend: init at 1.4.9
Date: Wed, 08 Jan 2025 20:26:55 +0000
Message-ID: <372180.rc1907824873@nixpkgs.nixlore.dev>
In-Reply-To: <372180.patch.7b09be17f503@nixpkgs.nixlore.dev>
References: <372180@nixpkgs.nixlore.dev> <372180.patch.7b09be17f503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372180#discussion_r1907824873
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windsend/package.nix b/pkgs/by-name/wi/windsend/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 ../../app_icon/web/icon-512.png $out/share/pixmaps/windsend.png
> +  '';
> +
> +  meta = {
> +    description = "Quickly and securely sync clipboard, transfer files and directories between devices";
> +    homepage = "https://github.com/doraemonkeys/WindSend";
> +    mainProgram = "WindSend";

This doesn't line up with the `exec`field in `makeDesktopItem`
