From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: assert valid backupDir path
Date: Wed, 07 Aug 2024 06:39:52 +0000
Message-ID: <325861.c2272732317@nixpkgs.nixlore.dev>
In-Reply-To: <325861@nixpkgs.nixlore.dev>
References: <325861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325861#issuecomment-2272732317
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks if `backupsDir` is not set.
