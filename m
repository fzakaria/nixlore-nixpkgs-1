From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Sat, 24 Feb 2024 06:58:05 +0000
Message-ID: <267890.rc1501359612@nixpkgs.nixlore.dev>
In-Reply-To: <267890.patch.3d1f0b5af0a5@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev> <267890.patch.3d1f0b5af0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#discussion_r1501359612
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -256,17 +256,15 @@ stdenv.mkDerivation rec {
>      cp -r $unpacked/lib $out/lib/vmware/
>  
>      ## VMware Tools + Virtual Printer

Just cosmetics, but maybe remove the ` + Virtual Printer` from the comment, since all install code related to printing has been removed?
