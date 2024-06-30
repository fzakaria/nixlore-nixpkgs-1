From: "gianmarcogg03" <gianmarcogg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Sun, 30 Jun 2024 11:29:58 +0000
Message-ID: <322621.c2198530032@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2198530032
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's unsafe path transitions on `/srv/nextcloud` and `/srv/nextcloud/config` (I have my state directory in this custom `/srv` directory instead of the normal `/var/lib`, is this a problem?).
