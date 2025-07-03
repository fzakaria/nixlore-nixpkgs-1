From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Many desktop entries for Krita & Okular
Date: Thu, 03 Jul 2025 20:38:44 +0000
Message-ID: <421790.c3033567208@nixpkgs.nixlore.dev>
In-Reply-To: <421790@nixpkgs.nixlore.dev>
References: <421790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421790#issuecomment-3033567208
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it could ne related to nautilus.

Here is the output:

```
find /run/current-system/sw/ ~/.nix-profile/ ~/.local/ -maxdepth 3 -name 'org.kde.krita.desktop'
/run/current-system/sw/share/applications/org.kde.krita.desktop
```

```
echo $XDG_DATA_DIRS | tr : '\n'
/nix/store/1gn5wzjwdkpyyx5v6av4xgli5rjhncz9-gnome-shell-extension-ddterm-61/share
/nix/store/qs0qccw02m0jmf8m1i6f274v3cyni56z-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0
/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/share/gsettings-schemas/gtk+3-3.24.49
/nix/store/b5xcfdnccfslm89c8kd3lajgb5drx3h4-shared-mime-info-2.4/share
/nix/store/s0x3b7rdkqrdq7b7whbb6y2xvxf27a9s-gnome-shell-48.1/share
/nix/store/qs0qccw02m0jmf8m1i6f274v3cyni56z-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0
/nix/store/c32l5amwpibpjsiymkzysfgxq4r9xi41-gtk4-4.18.5/share/gsettings-schemas/gtk4-4.18.5
/nix/store/7j0ajc35y2isl3zq97cz2kf17afn3wzw-gnome-keyring-48.0/share/gsettings-schemas/gnome-keyring-48.0
/nix/store/4rxbih5gzdrc29psiczbh2cgyzg639q7-mutter-48.2/share/gsettings-schemas/mutter-48.2
/nix/store/im0qdxcz9pz739kpi30ckcs9770k5sm4-evolution-data-server-3.56.1/share/gsettings-schemas/evolution-data-server-3.56.1
/nix/store/r0ifbvvyadi0kxfr79v8hpmzzh0sr6kd-gdm-48.0/share/gsettings-schemas/gdm-48.0
/nix/store/cki5jqp6n6qks2ihnh9xwfilrqr6gxyc-gnome-clocks-48.0/share/gsettings-schemas/gnome-clocks-48.0
/nix/store/ddbkn1m77vjx4gvxl90rw2f7hrvqdxyg-ibus-1.5.31/share/gsettings-schemas/ibus-1.5.31
/nix/store/mcs9ir8033s3c7qdl22kvyb7plq46fb5-gnome-settings-daemon-48.1/share/gsettings-schemas/gnome-settings-daemon-48.1
/nix/store/lwmv9vlbhmnj4bvd7y7bwxnhfbwbwzi6-pipewire-1.4.2/share/gsettings-schemas/pipewire-1.4.2
/nix/store/4pba9yyxniggfr7yganl3k43bs5fy26f-libgweather-4.4.4/share/gsettings-schemas/libgweather-4.4.4
/nix/store/wdj87d099vlk06i2lm46z2364scxfwp9-libnma-1.10.6/share/gsettings-schemas/libnma-1.10.6
/nix/store/s0x3b7rdkqrdq7b7whbb6y2xvxf27a9s-gnome-shell-48.1/share/gsettings-schemas/gnome-shell-48.1
/nix/store/qr414jjv7xs0k2i75dy048sk12rhjh1j-gnome-mimeapps/share
/nix/store/7q61wnc0wm245rqqs2031w6gmpnb43m5-desktops/share
/home/hani/.local/share/flatpak/exports/share
/var/lib/flatpak/exports/share
/home/hani/.nix-profile/share
/nix/profile/share
/home/hani/.local/state/nix/profile/share
/etc/profiles/per-user/hani/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/s0x3b7rdkqrdq7b7whbb6y2xvxf27a9s-gnome-shell-48.1/share/gsettings-schemas/gnome-shell-48.1
/nix/store/66ydq1miyiqc054mihbys210fwfg2bpg-gnome-session-48.0/share
/nix/store/qs0qccw02m0jmf8m1i6f274v3cyni56z-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0
/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/share/gsettings-schemas/gtk+3-3.24.49
/nix/store/mcs9ir8033s3c7qdl22kvyb7plq46fb5-gnome-settings-daemon-48.1/share/gsettings-schemas/gnome-settings-daemon-48.1
/nix/store/66ydq1miyiqc054mihbys210fwfg2bpg-gnome-session-48.0/share/gsettings-schemas/gnome-session-48.0
/nix/store/s0x3b7rdkqrdq7b7whbb6y2xvxf27a9s-gnome-shell-48.1/share
```
