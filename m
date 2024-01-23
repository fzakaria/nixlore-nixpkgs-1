From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: don't include gnome-themes-extra by default
Date: Tue, 23 Jan 2024 05:49:57 +0000
Message-ID: <278941.c1905335617@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941#issuecomment-1905335617
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find the problem in my config. I set `/org/gnome/desktop/interface/gtk-theme = "Adwaita-dark";` which breaks libreoffice. I set it to Adwaita and libreoffice use the dark theme correctly. JabRef still has the problem.
