From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] via: fix license metadata
Date: Sat, 21 Jun 2025 12:51:24 +0000
Message-ID: <418690.rc2160030039@nixpkgs.nixlore.dev>
In-Reply-To: <418690.rc2160008760@nixpkgs.nixlore.dev>
References: <418690@nixpkgs.nixlore.dev> <418690.rc2160008760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418690#discussion_r2160030039
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/via/package.nix b/pkgs/by-name/vi/via/package.nix
> @@ -36,7 +36,7 @@ appimageTools.wrapType2 {
>    meta = with lib; {
>      description = "Yet another keyboard configurator";
>      homepage = "https://caniusevia.com/";
> -    license = licenses.gpl3;
> +    license = licenses.unfreeRedistributable;

> Why do you consider it is redistributable? (I don't mean it should not be)

I am unsure. It claims to be gpl3, so I assumed that is their intention. However since it is clearly unfree I'm unsure how much weight "gpl3" carries here.
