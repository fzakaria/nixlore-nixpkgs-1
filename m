From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Tue, 01 Apr 2025 01:12:46 +0000
Message-ID: <372528.c2767774083@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2767774083
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it says inactive, I assume that's not right
```
○ xdg-desktop-portal-termfilechooser.service - Portal service (terminal file chooser implementation)
     Loaded: loaded (/etc/systemd/user/xdg-desktop-portal-termfilechooser.service; linked-runtime; preset: ignored)
     Active: inactive (dead)
```

To use the default wrapper, do I just remove the `yazi-wrapper.sh` in `~/.config/xdg-desktop-portal-termfilechooser` and keep the config the same?
