From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup systemd service fails to start: Config file has leading content, please remove everything
Date: Mon, 13 Jan 2025 12:08:42 +0000
Message-ID: <373147.c2586933947@nixpkgs.nixlore.dev>
In-Reply-To: <373147@nixpkgs.nixlore.dev>
References: <373147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373147#issuecomment-2586933947
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Shawn

thanks a bunch for looking into it and helping me out. With your comment i found out that /var/lib/nextcloud/config/config.php could be corrupted. When I try to inspect the file with less, less says the file looks binary and it doesn't show any content that makes sense. I don't know how to restore it there doesn't seem to be a backup from the updater as suggested in some forums. Maybe the nixos version doesn't make backups on updating.
