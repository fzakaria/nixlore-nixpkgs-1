From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pritunl-client: systemd service and client desktop don't exist.
Date: Fri, 13 Jun 2025 01:25:00 +0000
Message-ID: <414178.c2968703876@nixpkgs.nixlore.dev>
In-Reply-To: <414178@nixpkgs.nixlore.dev>
References: <414178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414178#issuecomment-2968703876
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I've added the desktop profile too using home manager
```
{
  xdg.desktopEntries = {
    pritunl-client = {
      name = "Pritunl Client";
      genericName = "VPN Client";
      comment = "Launch Pritunl Client";
      exec = "pritunl-client-electron";
      icon = "pritunl_client_electron";
      type = "Application";
      categories = [ "Network" "Utility" ];
      terminal = false;
    };
  };
}
```

https://github.com/sincorchetes/nixos-flake-hardware-profiles/blob/main/homeManager/applications/xdg-desktop-entries.nix
