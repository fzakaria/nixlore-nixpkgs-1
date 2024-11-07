From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass: fix missing tray icon
Date: Thu, 07 Nov 2024 10:14:14 +0000
Message-ID: <354181.rc1832415098@nixpkgs.nixlore.dev>
In-Reply-To: <354181.patch.aa3ca218252d@nixpkgs.nixlore.dev>
References: <354181@nixpkgs.nixlore.dev> <354181.patch.aa3ca218252d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354181#discussion_r1832415098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
> @@ -26,20 +26,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>      mkdir -p $out

This line can now be deleted
