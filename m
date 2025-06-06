From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Fri, 06 Jun 2025 19:04:36 +0000
Message-ID: <385295.c2950275275@nixpkgs.nixlore.dev>
In-Reply-To: <385295@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#issuecomment-2950275275
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, doesn't seem to be. @philipwilk does the `navidrome` user have access to your music folder or is it that adding it to ReadOnlyPaths is what grants it that access? I have my music folder group owned by the navidrome user so maybe that's why it works for me.

It is owned by nextcloud (for editing), but the group is set to users, which lets any user/service access it.
