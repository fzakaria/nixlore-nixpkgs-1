From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex: access to media libraries not working anymore
Date: Thu, 23 May 2024 17:06:43 +0000
Message-ID: <313879.c2127658199@nixpkgs.nixlore.dev>
In-Reply-To: <313879@nixpkgs.nixlore.dev>
References: <313879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313879#issuecomment-2127658199
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think you may also be able alter this setting on your system by something like
```
systemd.services.plex.serviceConfig.ProtectHome = lib.mkForce false;
```
where `false` could also be `"read-only"` or any other valid choice.
