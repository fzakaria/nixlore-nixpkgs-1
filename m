From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk is broken when installed alongside gnome and used outside of gnome
Date: Tue, 01 Oct 2024 07:02:43 +0000
Message-ID: <334260.c2384956559@nixpkgs.nixlore.dev>
In-Reply-To: <334260@nixpkgs.nixlore.dev>
References: <334260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334260#issuecomment-2384956559
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue, where Plasma6 recently adds `xdg-desktop-portal-gtk` (without override flag).  When Gnome is also enabled, this causes build failures because now building `user-units` tries to create an `xdg-desktop-portal-gtk.service` symlink to both variants of `xdg-desktop-portal-gtk`. -.-
