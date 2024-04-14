From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synology-drive-client: 3.4.0-15724 -> 3.5.0-16084
Date: Sun, 14 Apr 2024 13:43:55 +0000
Message-ID: <303511.rc1564732182@nixpkgs.nixlore.dev>
In-Reply-To: <303511.rc1562141967@nixpkgs.nixlore.dev>
References: <303511@nixpkgs.nixlore.dev> <303511.rc1562141967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303511#discussion_r1564732182
X-GitHub-Login: herbetom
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

Not really familiar with darwin, what i just noticed is that the following page looks rather empty:

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.synology-drive-client.x86_64-darwin

In comparison x86_64-linux has some jobs:

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.synology-drive-client.x86_64-linux

So it probably would be good if there was some verification wheter it even works without the bump.

Not sure about the policies regarding this but one could also consider dropping darwin support ...
