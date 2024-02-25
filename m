From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Sun, 25 Feb 2024 11:53:20 +0000
Message-ID: <267890.rc1501804336@nixpkgs.nixlore.dev>
In-Reply-To: <267890.rc1501359612@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev> <267890.rc1501359612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#discussion_r1501804336
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -256,17 +256,15 @@ stdenv.mkDerivation rec {
>      cp -r $unpacked/lib $out/lib/vmware/
>  
>      ## VMware Tools + Virtual Printer

Done.
