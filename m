From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Fri, 29 Dec 2023 06:09:07 +0000
Message-ID: <271658.rc1438004204@nixpkgs.nixlore.dev>
In-Reply-To: <271658.rc1437891820@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.rc1437891820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1438004204
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/clash-verge/default.nix b/pkgs/applications/networking/clash-verge/default.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    ln -s ${lib.getExe clash-meta} $out/bin/clash-meta
> +    ln -s ${lib.getExe mihomo} $out/bin/clash-meta

> Is this still called clash-meta?

`clash-verge` has not changed the name yet.
