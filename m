From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Mon, 27 Apr 2026 15:27:23 +0000
Message-ID: <292851.c4328258154@nixpkgs.nixlore.dev>
In-Reply-To: <292851@nixpkgs.nixlore.dev>
References: <292851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292851#issuecomment-4328258154
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 I was trying to setup backups and noticed that running `systemctl kill -s USR1 vaultwarden.service` saves the database in /var/lib/vaultwarden even though I have set backupDir to /var/backup/vaultwarden ...
