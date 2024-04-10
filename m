From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Wed, 10 Apr 2024 11:48:11 +0000
Message-ID: <303085.rc1559298646@nixpkgs.nixlore.dev>
In-Reply-To: <303085@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#discussion_r1559298646
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hiddify-next/default.nix b/pkgs/applications/networking/hiddify-next/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --replace 'LD_LIBRARY_PATH=usr/lib ' ''''''
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Multi-platform auto-proxy client (appimage version)";
> +    longDescription = ''
> +      Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc. It’s an open-source, secure and ad-free.

cc-by-nc-sa-40 is not an open source license. It's not approved by OSI nor FSF.
