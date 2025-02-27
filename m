From: "andreashgk" <andreashgk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: Crash when opening file picker
Date: Thu, 27 Feb 2025 23:52:40 +0000
Message-ID: <385645.c2689370629@nixpkgs.nixlore.dev>
In-Reply-To: <385645@nixpkgs.nixlore.dev>
References: <385645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385645#issuecomment-2689370629
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems more about the XDG desktop portal that manages the filepicker, in this case the GTK portal, than Prismlauncher.
> 
> Could you check if `xdg-desktop-portal-gtk.service` is up and running?

It did indeed fail to start, but even after starting it the same crash occurs.
