From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Mon, 10 Jun 2024 23:04:59 +0000
Message-ID: <294588.c2159453288@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-2159453288
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `journalctl -b | grep systemd-tmpfiles` show anything useful? In my case I had a similar `Detected unsafe path transition` message. Fixing the permissions of `services.nextcloud.datadir` fixed it for me.
