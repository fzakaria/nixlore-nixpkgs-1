From: "danbulant" <danbulant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-block-notify: init at 0.7.11
Date: Fri, 26 Jul 2024 07:43:51 +0000
Message-ID: <327891.rc1692647479@nixpkgs.nixlore.dev>
In-Reply-To: <327891.rc1692636052@nixpkgs.nixlore.dev>
References: <327891@nixpkgs.nixlore.dev> <327891.rc1692636052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327891#discussion_r1692647479
X-GitHub-Login: danbulant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/eworm-de/udev-block-notify";
> +    description = "Notify about udev block events";
> +    mainProgram = "udev-block-notify";
> +    license = lib.licenses.gpl3Only;

Missed that, thanks, I looked into license and wasn't sure if it was gpl3 or gpl3 and above and so erred on the safer side..
