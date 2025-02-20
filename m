From: "body20002" <body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Thu, 20 Feb 2025 20:08:31 +0000
Message-ID: <372528.c2672568233@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2672568233
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > not sure tbh how to test a systemd service but the binary compiles and seems to working
> 
> Just ensure that it works as expected when added to xdg.portal.extraPortals. That will handle using the systemd service.

It does work with `xdg.portal.extraPortals`.
