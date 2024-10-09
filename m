From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Wed, 09 Oct 2024 21:06:19 +0000
Message-ID: <340874.c2403429302@nixpkgs.nixlore.dev>
In-Reply-To: <340874@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2403429302
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But does it enable the service? I tried to do the same thing with user services from my config and it didn't seem so. Maybe `systemd.user.services.waybar.enable = true` is needed?
