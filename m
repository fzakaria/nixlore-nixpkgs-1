From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: fix dbus service location
Date: Sat, 28 Dec 2024 21:04:54 +0000
Message-ID: <368873.c2564469092@nixpkgs.nixlore.dev>
In-Reply-To: <368873@nixpkgs.nixlore.dev>
References: <368873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368873#issuecomment-2564469092
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context:
- This package is emiting the dbus services into `$out/share/dbus-1/service`
- It should emit into `$out/share/dbus-1/services` as you can check in `/run/current-system/sw`
