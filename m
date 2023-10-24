From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oculante: GLib-GIO-ERROR **: 18:06:07.730: No GSettings schemas are installed on the system
Date: Tue, 24 Oct 2023 18:05:12 +0000
Message-ID: <263176.c1777757523@nixpkgs.nixlore.dev>
In-Reply-To: <263176@nixpkgs.nixlore.dev>
References: <263176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263176#issuecomment-1777757523
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what settings are relevant as an answer to your question. I'm using gtk programs etc. without issues and wanted to convey that i don't have KDE or Gnome desktop installed so there might be something missing that is already installed by default on many systems.

I've set
```
  programs.hyprland.enable = true;
