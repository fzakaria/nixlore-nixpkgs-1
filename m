From: "discapes" <discapes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Thu, 04 Jul 2024 09:37:05 +0000
Message-ID: <274554.c2208541481@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2208541481
X-GitHub-Login: discapes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also figured out how to get the gtk portal working on Hyprland, and presumably other WM:s as well. 
```
  xdg.portal.extraportals = [ pkgs.xdg-desktop-portal-gtk ];
```
This makes dark mode also apply to programs like firefox that only support the portal, and makes ADW_DISABLE_PORTAL unnecessary.
