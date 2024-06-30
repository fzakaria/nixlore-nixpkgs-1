From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Sun, 30 Jun 2024 11:23:46 +0000
Message-ID: <322621.c2198528407@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2198528407
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They still are even though you switched to Nextcloud 29? I think we found the problem then.

Can you please check if `systemd-tmpfiles` has any mentions of unsafe path transitions?
