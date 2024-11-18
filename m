From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud non-default datadir results in empty configuration directory
Date: Mon, 18 Nov 2024 22:35:14 +0000
Message-ID: <356973.c2484275673@nixpkgs.nixlore.dev>
In-Reply-To: <356973@nixpkgs.nixlore.dev>
References: <356973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356973#issuecomment-2484275673
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wueestry my theory is that the file is created before the `/mnt/...` stuff gets mounted. Can you `umount` the datadir and check if there's a symlink in the mount's directory then?

How are you mounting the filesystem btw?
