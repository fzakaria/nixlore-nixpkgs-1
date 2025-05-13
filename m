From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Can't write to `config` or `apps` directory
Date: Tue, 13 May 2025 09:38:59 +0000
Message-ID: <403785.c2875766300@nixpkgs.nixlore.dev>
In-Reply-To: <403785@nixpkgs.nixlore.dev>
References: <403785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403785#issuecomment-2875766300
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't share the `systemctl status` otuput, but the entire `journalctl` log from failed services, this only gives the last few entries.

That said, what permissions does the datadir have?
