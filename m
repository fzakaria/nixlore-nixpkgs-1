From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell /tmp/ directories deleted while still in use
Date: Fri, 03 May 2024 23:44:46 +0000
Message-ID: <299272.c2093890908@nixpkgs.nixlore.dev>
In-Reply-To: <299272@nixpkgs.nixlore.dev>
References: <299272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299272#issuecomment-2093890908
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"actively in use by a shell" isn't something that systemd-tmpfiles can quantify.  the correct way to keep tempfiles from being deleted is to periodically bump their mtime.
