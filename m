From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: stop depending on gnome-settings-daemon at runtime
Date: Thu, 10 Apr 2025 19:17:42 +0000
Message-ID: <347739.c2794923294@nixpkgs.nixlore.dev>
In-Reply-To: <347739@nixpkgs.nixlore.dev>
References: <347739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347739#issuecomment-2794923294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I removed gnome-desktop again. Only removing runtime dependencies from gnome-settings-daemon already did a little improvement on my system and it is very cheap for us.

```
colord: 1.4.6 → ∅, -3742.9 KiB
gcr: 4.3.1 → ∅, -2077.1 KiB
geocode-glib: 3.26.4 → ∅, -218.7 KiB
gnome-session-ctl: 47.0.1 → ∅, -37.6 KiB
gnome-settings-daemon: 47.2 → 47.2-gsettings, -6814.5 KiB
libgnomekbd: 3.28.1 → ∅, -689.5 KiB
libgweather: 4.4.4 → ∅, -23408.9 KiB
libxklavier: 5.4 → ∅, -158.8 KiB
```
