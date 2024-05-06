From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting with bcachefs compression on is broken
Date: Mon, 06 May 2024 02:13:41 +0000
Message-ID: <309388.c2095083644@nixpkgs.nixlore.dev>
In-Reply-To: <309388@nixpkgs.nixlore.dev>
References: <309388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309388#issuecomment-2095083644
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using systemd in initrd? (`boot.initrd.systemd.enable`)

Bcachefs as root won't boot with that. 

Please provide logs so we can help further.
