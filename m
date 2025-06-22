From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-glib-translator: adress code review
Date: Sun, 22 Jun 2025 16:05:28 +0000
Message-ID: <418736.rc2160391417@nixpkgs.nixlore.dev>
In-Reply-To: <418736.rc2160343815@nixpkgs.nixlore.dev>
References: <418736@nixpkgs.nixlore.dev> <418736.rc2160343815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418736#discussion_r2160391417
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
> @@ -19,7 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "vala-panel-project";
>      repo = "vala-panel-appmenu";
>      tag = finalAttrs.version;
> -    fetchSubmodules = true;
>      hash = "sha256-v5J3nwViNiSKRPdJr+lhNUdKaPG82fShPDlnmix5tlY=";

Yes, multiple times. Don't know why it didn't change
