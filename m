From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: add libnotify; fix notifications
Date: Sun, 07 Jan 2024 20:15:06 +0000
Message-ID: <279306.r1807864750@nixpkgs.nixlore.dev>
In-Reply-To: <279306@nixpkgs.nixlore.dev>
References: <279306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279306#pullrequestreview-1807864750
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Guessing there's some magic undocumented envvar that dbus needs, can't figure that out. Anyway, I don't see a reason to block the change given the clear difference in logs on your end.

And I believe notashelf uses nix-ld, which would explain that.

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
