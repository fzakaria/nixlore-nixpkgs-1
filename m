From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor service fails to start after nixos-rebuild switch
Date: Fri, 19 Jan 2024 13:18:26 +0000
Message-ID: <273164.c1900413575@nixpkgs.nixlore.dev>
In-Reply-To: <273164@nixpkgs.nixlore.dev>
References: <273164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273164#issuecomment-1900413575
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening this issue as unresolved. Currently on 24.05.20240117.842d9d8 and this issue seems to be persisting after a nixos-rebuild:

    reloading the following units: apparmor.service, dbus.service
    Job for apparmor.service failed.
    See "systemctl status apparmor.service" and "journalctl -xeu apparmor.service" for details.
