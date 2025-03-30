From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question / Request: rofimoji as rofi mode
Date: Sun, 30 Mar 2025 18:19:21 +0000
Message-ID: <394618.c2764684401@nixpkgs.nixlore.dev>
In-Reply-To: <394618@nixpkgs.nixlore.dev>
References: <394618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394618#issuecomment-2764684401
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
package = pkgs.rofi-wayland.override { plugins = [ pkgs.rofi-emoji pkgs.rofimoji ]; };
```

Installs rofi-emoji as a mode but not rofimoji, so I'm guessing it's the package and not home manager

I was hoping to use rofimoji for the bunch of extra unicode and kaomoji, if you're wondering why I'm not going with the plugin that is working
