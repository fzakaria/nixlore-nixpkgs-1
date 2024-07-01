From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Mon, 01 Jul 2024 09:57:33 +0000
Message-ID: <322621.c2199726470@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2199726470
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is precisely the problem, `/srv` must be owned by either root or nextcloud. See https://github.com/systemd/systemd/issues/19618#issuecomment-843273818 for a more detailed explanation.
