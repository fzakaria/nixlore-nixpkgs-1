From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.35.0 -> 0.36.0; hyprlandPlugins.hy3: 0.35.0 -> unstable-2024-02-23
Date: Mon, 11 Mar 2024 08:43:15 +0000
Message-ID: <292279.c1987886471@nixpkgs.nixlore.dev>
In-Reply-To: <292279@nixpkgs.nixlore.dev>
References: <292279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292279#issuecomment-1987886471
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i set 
```  
  programs.hyprland = {
    enable = true;
    xwayland.enable = false;
  };
```
`xwayland` still gets installed as a dependency (hyprland-0.36.0 -> wlroots-hyprland-0.18.0-dev -> xwayland-23.2.4). Is this the way it's meant to be?
