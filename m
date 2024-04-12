From: "jcouyang" <jcouyang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synology-drive-client: 3.4.0-15724 -> 3.5.0-16084
Date: Fri, 12 Apr 2024 07:26:38 +0000
Message-ID: <303511.rc1562141967@nixpkgs.nixlore.dev>
In-Reply-To: <303511.patch.d2bc1006a686@nixpkgs.nixlore.dev>
References: <303511@nixpkgs.nixlore.dev> <303511.patch.d2bc1006a686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303511#discussion_r1562141967
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -30,7 +30,7 @@ let
>  
>      src = fetchurl {
>        url = "${baseUrl}/${version}/Ubuntu/Installer/synology-drive-client-${buildNumber}.x86_64.deb";
> -      sha256 = "sha256-Zf6JMghXy8ODbR4MhVSPmD4QDu003MTc7YNfbiRVRoY=";
> +      sha256 = "sha256-Spl6DC+wf+JaXjwH2ecraySo1VtA+EiI3/TWw9UOSA8=";

Should sha for mac version also be updated?
