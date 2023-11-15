From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add missing gstreamer dependencies
Date: Wed, 15 Nov 2023 20:23:41 +0000
Message-ID: <267722.rc1394752971@nixpkgs.nixlore.dev>
In-Reply-To: <267722.patch.a0ff671b9648@nixpkgs.nixlore.dev>
References: <267722@nixpkgs.nixlore.dev> <267722.patch.a0ff671b9648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267722#discussion_r1394752971
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -25,6 +25,8 @@ python3.pkgs.buildPythonApplication rec {
>  
>    buildInputs = [
>      wrapGAppsHook

Ok. You can came to the same conclusion. `wrapGAppsHook` can be moved to nativeBuildInputs if we are already at it.
