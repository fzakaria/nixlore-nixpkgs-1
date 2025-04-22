From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.2.4 -> 6.0.1
Date: Tue, 22 Apr 2025 00:16:04 +0000
Message-ID: <391563.c2819754180@nixpkgs.nixlore.dev>
In-Reply-To: <391563@nixpkgs.nixlore.dev>
References: <391563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391563#issuecomment-2819754180
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though, now that I looked into it, you can only make a backup in a version which still used the older schema version, so the backup should have been made before you upgraded your system.
You *could* just use the older nixpkgs revision with gramps 5.2.1, but it might be better to warn users in the release notes anyways.
