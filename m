From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remote-desktop-manager: init at 2023.3.1.4
Date: Thu, 29 Feb 2024 00:15:54 +0000
Message-ID: <277724.rc1506827755@nixpkgs.nixlore.dev>
In-Reply-To: <277724.patch.f3fd8204d598@nixpkgs.nixlore.dev>
References: <277724@nixpkgs.nixlore.dev> <277724.patch.f3fd8204d598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277724#discussion_r1506827755
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remote-desktop-manager/default.nix b/pkgs/applications/networking/remote/remote-desktop-manager/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    substituteInPlace $out/bin/remotedesktopmanager $out/share/applications/remotedesktopmanager.desktop \
> +      --replace /usr/lib $out/usr/lib \
> +      --replace /usr/share $out/usr/share
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://devolutions.net/remote-desktop-manager/";
> +    description = "Remote Desktop Manager (RDM) centralizes all remote connections on a single platform that is securely shared between users and across the entire team";

```suggestion
    description = "Centralize all remote RDP/ connections on a single platform, securely shared between users or entire teams";
    longDescription = ''
      Remote Desktop Manager (RDM) centralizes all remote connections on a
      single platform that is securely shared between users and across the 
      entire team.

      Supports the widest choice of connections, including Microsoft RDP,
      RealVNC, RemoteFX, TightVNC, UltraVNC, ICA, HDX, LogMeIn, TeamViewer, RGS, 
      DameWare, Radmin, pcAnywhere, Telnet, RAW, rlogin, XWindow, Hyper-V, 
      Citrix, VMware, Web, Virtual Protocol Network, FTP, FTPS, SFTP, 
      SSH and more.
      RDM also offers integrated VPN connection management with Microsoft 
      Cisco, SonicWall and IPSecVPN, while also offering a full list of add-ons,
      including Nortel, Avaya and Watchguard, to mention just a few.
    '';
```
