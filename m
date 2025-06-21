From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] via: fix license metadata
Date: Sat, 21 Jun 2025 13:00:30 +0000
Message-ID: <418690.rc2160032124@nixpkgs.nixlore.dev>
In-Reply-To: <418690.rc2160008760@nixpkgs.nixlore.dev>
References: <418690@nixpkgs.nixlore.dev> <418690.rc2160008760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418690#discussion_r2160032124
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

> `# Upstream claims to be GPL-3 but doesn't release source code`

Done.
