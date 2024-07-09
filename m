From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: assert valid backupDir path
Date: Tue, 09 Jul 2024 16:28:40 +0000
Message-ID: <325861.r2166854291@nixpkgs.nixlore.dev>
In-Reply-To: <325861@nixpkgs.nixlore.dev>
References: <325861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325861#pullrequestreview-2166854291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually we can make this way simpler by just excluding the backup directory at https://github.com/NixOS/nixpkgs/blob/28c8c6747769044be065bb266e834ab0e36e0c77/nixos/modules/services/security/vaultwarden/backup.sh#L21
