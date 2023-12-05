From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard issues since upgrading to 23.11
Date: Tue, 05 Dec 2023 18:25:50 +0000
Message-ID: <271866.c1841367700@nixpkgs.nixlore.dev>
In-Reply-To: <271866@nixpkgs.nixlore.dev>
References: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866#issuecomment-1841367700
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried reloading your gsettings? I remember that helped me in the past with custom keymaps:
> 
> ```
> gsettings reset org.gnome.desktop.input-sources xkb-options
> gsettings reset org.gnome.desktop.input-sources sources
> ```
> 
> And lock out and back in again.

I currently do not have anything Gnome installed. (Currently on labwc)
