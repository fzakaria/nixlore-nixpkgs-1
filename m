From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscaler: 1.4.0 -> 1.4.1
Date: Wed, 04 Dec 2024 22:06:06 +0000
Message-ID: <361670.c2518656493@nixpkgs.nixlore.dev>
In-Reply-To: <361670@nixpkgs.nixlore.dev>
References: <361670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361670#issuecomment-2518656493
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did see this update, but wanted to see whether ryantm bot would pick it up, seems that is not the case. So i'll update when i see it in the future.

r-ryantm will always update packages with a (working) updateScript that build...eventually

The backlog of packages to run update checks for is pretty big, so it can take some time for it to come back around to your package. You can see this in the [logs](https://nixpkgs-update-logs.nix-community.org/upscaler/) of this package for example, where the last check was November 20th (before the tag was made)

Cases like that are why it's still helpful to manually bump packages -- which [`./maintainers/scripts/update.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix) is really great for BTW. r-ryantm is just another tool to help you out
