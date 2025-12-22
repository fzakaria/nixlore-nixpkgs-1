From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nextcloud datadir change tricks writing config.php
Date: Mon, 22 Dec 2025 11:17:43 +0000
Message-ID: <369585.c3681634328@nixpkgs.nixlore.dev>
In-Reply-To: <369585@nixpkgs.nixlore.dev>
References: <369585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369585#issuecomment-3681634328
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as this is a case of mishandled permissions. See the relevant section about unsafe path transitions in https://nixos.org/manual/nixos/stable/#module-services-nextcloud-pitfalls-during-upgrade for why systemd-tmpfiles isn't doing the right thing here.
