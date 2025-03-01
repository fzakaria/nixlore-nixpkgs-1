From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: error while loading secretFile
Date: Sat, 01 Mar 2025 14:58:53 +0000
Message-ID: <386112.c2692270712@nixpkgs.nixlore.dev>
In-Reply-To: <386112@nixpkgs.nixlore.dev>
References: <386112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386112#issuecomment-2692270712
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like `systemctl restart phpfpm-nextcloud.service` clears the cache, so a workaround could be something like https://github.com/ryantm/agenix/issues/84 - but it's be nicer to be able to solve it on the nextcloud side somehow.
