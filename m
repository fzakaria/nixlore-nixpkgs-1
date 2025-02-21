From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Fri, 21 Feb 2025 20:21:27 +0000
Message-ID: <289473.c2675467859@nixpkgs.nixlore.dev>
In-Reply-To: <289473@nixpkgs.nixlore.dev>
References: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473#issuecomment-2675467859
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just want to add here that the backup script only backs up sqllite database. Meaning if you had attachments, they will be lost (like certs or keys). You **have to** back up those files too. If we add a backup script it should do a complete job since it can be misleading.

For me it backups more than just the DB. Maybe because i have `attachments` or `icon_cache` below `DATA_FOLDER`. Which i use at standard location since i am not sure if the `DATA_FOLDER` config entry is honored by now.

it seems to be done in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/vaultwarden/backup.sh
