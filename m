From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Mon, 17 Mar 2025 15:26:29 +0000
Message-ID: <367248.r2691016651@nixpkgs.nixlore.dev>
In-Reply-To: <367248@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#pullrequestreview-2691016651
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
I just have some warnings about GTK when launching imager:
```
[nix-shell:~/.cache/nixpkgs-review/pr-367248-5]$ imager 
IMAGER specific GILDAS Version: Version 4.4-01 30-Nov-2024 () executable tree
Gtk-Message: 16:24:11.381: Failed to load module "atk-bridge": 'gtk_module_display_init': /nix/store/43dhm5mmv6gnm8is328x3raa1wd49xls-gtk+-2.24.33/lib/gtk-2.0/modules/libgail.so: undefined symbol: gtk_module_display_init

(imager:250025): Gtk-WARNING **: 16:24:11.388: Unable to locate theme engine in module_path: "adwaita",

(imager:250025): Gtk-WARNING **: 16:24:11.392: Unable to locate theme engine in module_path: "murrine",

(imager:250025): Gtk-WARNING **: 16:24:11.392: Unable to locate theme engine in module_path: "murrine",

(imager:250025): Gtk-WARNING **: 16:24:11.393: Unable to locate theme engine in module_path: "adwaita",
Gtk-Message: 16:24:11.394: Failed to load module "canberra-gtk-module"
W-GREG,  Defining VIEWER mode

I-IMAGER,  Program version is 4.4-01  30-Nov-2024 
[...]
```

Reviewed-by: bzizou <bzizou@users.noreply.github.com>
