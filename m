From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Sun, 30 Jun 2024 13:21:59 +0000
Message-ID: <322621.c2198562277@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2198562277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gianmarcogg03 which user owns `/srv/nextcloud`?

systemd-tmpfiles will refuse to create directories owned by another user unless the parent directories are owned by the same user or root.
