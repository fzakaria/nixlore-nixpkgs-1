From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: make `archive.dir.tar` reproducible
Date: Mon, 03 Mar 2025 11:03:38 +0000
Message-ID: <384987.c2694006250@nixpkgs.nixlore.dev>
In-Reply-To: <384987@nixpkgs.nixlore.dev>
References: <384987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384987#issuecomment-2694006250
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(slightly updated to remove options that don't make sense for `tar uf` and keeping the timestamp from the .tar.gz instead of SOURCE_DATE_EPOCH)
