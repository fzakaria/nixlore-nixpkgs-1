From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Fri, 22 Mar 2024 23:09:12 +0000
Message-ID: <297152.r1955933519@nixpkgs.nixlore.dev>
In-Reply-To: <297152@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#pullrequestreview-1955933519
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built successfully.  looks pretty good!

it does output to `/sbin` also, maybe that should be deleted in a postInstall hook?
