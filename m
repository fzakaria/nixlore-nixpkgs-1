From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: Crash when opening file picker
Date: Fri, 28 Feb 2025 00:15:13 +0000
Message-ID: <385645.c2689398322@nixpkgs.nixlore.dev>
In-Reply-To: <385645@nixpkgs.nixlore.dev>
References: <385645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385645#issuecomment-2689398322
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting manually doesn't solve the issue, DBUS is some obscure arcane blackbox that works in mysterious ways.

Restart your session and see if you can replicate the issue *before* the xdg portal crashes. I've been experiencing something similar on Webcord, where xdg-desktop-portal-hyprland and xdg-desktop-portal-gtk both crash the second I open the file picker. I suspect that this is a Hyprland bug, not Prismlauncher.
