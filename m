From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 58 -> 62
Date: Sun, 18 May 2025 06:09:57 +0000
Message-ID: <402428.c2888796555@nixpkgs.nixlore.dev>
In-Reply-To: <402428@nixpkgs.nixlore.dev>
References: <402428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402428#issuecomment-2888796555
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The lack of dark mode is probably because it is still using plain GTK 3. Should be fixed when libadwaita migration is complete https://github.com/GSConnect/gnome-shell-extension-gsconnect/issues/1736.
> 
> Or you can install `gnome-themes-extra` package and enable `Adwaita Dark` theme, see https://github.com/GSConnect/gnome-shell-extension-gsconnect/issues/1580

Alternatively there's also `adw-gtk3` for unified looks
