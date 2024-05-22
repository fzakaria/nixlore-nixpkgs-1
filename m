From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `smplayer` and `vlc` do not run under GNOME Wayland
Date: Wed, 22 May 2024 16:00:33 +0000
Message-ID: <313695.c2125154409@nixpkgs.nixlore.dev>
In-Reply-To: <313695@nixpkgs.nixlore.dev>
References: <313695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313695#issuecomment-2125154409
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after some messing around... I changed from `lightdm` to `gdm` as session manager, and Xwayland applications now work!
