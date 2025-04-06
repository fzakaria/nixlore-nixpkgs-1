From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beeper_3.110.1_=E2=86=92_4.0.623?=
Date: Sun, 06 Apr 2025 20:14:11 +0000
Message-ID: <389967.c2781630705@nixpkgs.nixlore.dev>
In-Reply-To: <389967@nixpkgs.nixlore.dev>
References: <389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2781630705
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference. Is there something I'm missing?

```fish
bat /nix/store/93dh78sz5vxkm1kgym72zkg11hndr20k-beeper-4.0.584/share/applications/beepertexts.desktop
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: /nix/store/93dh78sz5vxkm1kgym72zkg11hndr20k-beeper-4.0.584/share/applications/beepertexts.desktop
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ [Desktop Entry]
   2   │ Name=Beeper
   3   │ Exec=beeper --no-sandbox %U
   4   │ Terminal=false
   5   │ Type=Application
   6   │ Icon=beepertexts
   7   │ StartupWMClass=Beeper
   8   │ X-AppImage-Version=4.0.584
   9   │ Comment=The ultimate messaging app
  10   │ MimeType=x-scheme-handler/beeper;
  11   │ Categories=Network;
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```

```fish
ll /nix/store/93dh78sz5vxkm1kgym72zkg11hndr20k-beeper-4.0.584/share/icons/hicolor/512x512/apps/
.r--r--r-- 111k root 31 Dec  1969 beepertexts.png
```

```fish
echo $XDG_DATA_DIRS
/nix/store/fwx5j57s6m63yx10xf3z4i7r4f1fmshz-shared-mime-info-2.4/share:/nix/store/lb38czk58q579sdangnijp3b2z3hkl9i-gnome-shell-47.4/share:/nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1/share/gsettings-schemas/gsettings-desktop-schemas-47.1:/nix/store/jlbffm71ylch5dyw44g2p2c857p1yqjv-gtk4-4.16.12/share/gsettings-schemas/gtk4-4.16.12:/nix/store/n4sg3nwk2xm9i74bk0hgqaxar2whhajb-gnome-keyring-46.2/share/gsettings-schemas/gnome-keyring-46.2:/nix/store/ly4gyhaw132yxham3c4s67k0zby8dlwv-mutter-47.5/share/gsettings-schemas/mutter-47.5:/nix/store/86pm4niblg82nz1sxkafsxhhgw52mrj8-evolution-data-server-3.54.3/share/gsettings-schemas/evolution-data-server-3.54.3:/nix/store/gyl9i73gz08gwpdb68kp4maljrwv9xz7-gdm-47.0/share/gsettings-schemas/gdm-47.0:/nix/store/hn7m9k3pg8hfwy694rk21rlin1xccz3h-gnome-clocks-47.0/share/gsettings-schemas/gnome-clocks-47.0:/nix/store/md7vqs2sng1wv3hp11hyl2jy8mg4kasd-ibus-1.5.31/share/gsettings-schemas/ibus-1.5.31:/nix/store/433ipd9axfqx86mm6s9wn6ix4gpd91si-gnome-settings-daemon-47.2/share/gsettings-schemas/gnome-settings-daemon-47.2:/nix/store/xir78j1r5bk42jjxsszjwfx93sjc0d93-pipewire-1.4.1/share/gsettings-schemas/pipewire-1.4.1:/nix/store/i3nsbbvvj4bj2km2g30nv5g9nv2hnn21-libgweather-4.4.4/share/gsettings-schemas/libgweather-4.4.4:/nix/store/m9i8wid706xa7mhs97y3xn3a52082s4l-libnma-1.10.6/share/gsettings-schemas/libnma-1.10.6:/nix/store/lb38czk58q579sdangnijp3b2z3hkl9i-gnome-shell-47.4/share/gsettings-schemas/gnome-shell-47.4:/nix/var/nix/profiles/default/share:/etc/profiles/per-user/andy/share:/usr/share/ubuntu:/usr/local/share:/usr/share:/var/lib/snapd/desktop:/home/andy/.nix-profile/share/applications:/nix/store/mzpqxk2x7lbfpj5hk5q47ygi1rm3jqkp-gnome-mimeapps/share:/nix/store/gzb8byb2jh9sq4lwx5hhfqsc1zkmvm0g-desktops/share:/home/andy/.nix-profile/share:/nix/profile/share:/home/andy/.local/state/nix/profile/share:/etc/profiles/per-user/andy/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/lb38czk58q579sdangnijp3b2z3hkl9i-gnome-shell-47.4/share/gsettings-schemas/gnome-shell-47.4:/nix/store/rk8kf8qqnkkxq40ahx4z0k16r4kbmrff-gnome-shell-extensions-47.4/share/gsettings-schemas/gnome-shell-extensions-47.4:/home/andy/.nix-profile/share:/nix/var/nix/profiles/default/share:/nix/store/fabm0m2hgfzg8g63rh2nj09if74frcin-gnome-session-47.0.1/share:/nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1/share/gsettings-schemas/gsettings-desktop-schemas-47.1:/nix/store/s6sg70v6kkwmgkd6nv0rjr5kr28m9777-gtk+3-3.24.48/share/gsettings-schemas/gtk+3-3.24.48:/nix/store/433ipd9axfqx86mm6s9wn6ix4gpd91si-gnome-settings-daemon-47.2/share/gsettings-schemas/gnome-settings-daemon-47.2:/nix/store/fabm0m2hgfzg8g63rh2nj09if74frcin-gnome-session-47.0.1/share/gsettings-schemas/gnome-session-47.0.1:/nix/store/lb38czk58q579sdangnijp3b2z3hkl9i-gnome-shell-47.4/share
```

```fish
ll /etc/profiles/per-user/andy/share/icons/hicolor/512x512/apps/beepertexts.png
lrwxrwxrwx - root 31 Dec  1969 /etc/profiles/per-user/andy/share/icons/hicolor/512x512/apps/beepertexts.png -> /nix/store/93dh78sz5vxkm1kgym72zkg11hndr20k-beeper-4.0.584/share/icons/hicolor/512x512/apps/beepertexts.png
```
