From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Generate host keys if not set
Date: Mon, 04 Mar 2024 17:35:22 +0000
Message-ID: <292036.c1977117990@nixpkgs.nixlore.dev>
In-Reply-To: <292036@nixpkgs.nixlore.dev>
References: <292036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292036#issuecomment-1977117990
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be possible to create the key in a persistent place?
Like e.g. "/etc/secrets" as mentioned in the Wiki?
https://nixos.wiki/wiki/Remote_disk_unlocking
