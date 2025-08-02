From: "zincentimeter" <zincentimeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gtk4_4.16.12_=E2=86=92_4.18.12?=
Date: Sat, 02 Aug 2025 17:54:56 +0000
Message-ID: <391242.c3146642476@nixpkgs.nixlore.dev>
In-Reply-To: <391242@nixpkgs.nixlore.dev>
References: <391242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391242#issuecomment-3146642476
X-GitHub-Login: zincentimeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's a fix in it
> 
> 👀 Out of curiosity which exact upstream fix are you looking for? Asking since gtk4 [we ship](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/libraries/gtk/4.x.nix) is already the [latest stable](https://download.gnome.org/sources/gtk/4.18/) (4.18.6) and 4.18.12 does not exist.

Hi. I was looking for a cursor size fix [here](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/7760), mentioned in [a ghostty discussion](https://github.com/ghostty-org/ghostty/discussions/3167#discussioncomment-11671985). So basically the mouse cursor size with 48px in gtk4 apps is very weird and blurry, and gtk4 4.18 fixed the way it handles non-integer multiple of cursor size.
