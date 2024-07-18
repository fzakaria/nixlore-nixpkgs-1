From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: fix GParted not running on Wayland
Date: Thu, 18 Jul 2024 05:14:34 +0000
Message-ID: <328086.c2235369763@nixpkgs.nixlore.dev>
In-Reply-To: <328086@nixpkgs.nixlore.dev>
References: <328086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328086#issuecomment-2235369763
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it's still not working for me (on GNOME Wayland):

```
.cache/nixpkgs-review/pr-328086 via  impure (review-shell) took 2s 
❯ results/gparted/bin/gparted 
localuser:root being added to access control list

(gpartedbin:201395): Gtk-WARNING **: 13:14:04.020: cannot open display: 
localuser:root being removed from access control list

.cache/nixpkgs-review/pr-328086 via  impure (review-shell) took 3s 
❯ echo $WAYLAND_DISPLAY $DISPLAY 
wayland-0 :0
```
