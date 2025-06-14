From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Sat, 14 Jun 2025 19:11:48 +0000
Message-ID: <416733.c2973022132@nixpkgs.nixlore.dev>
In-Reply-To: <416733@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#issuecomment-2973022132
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although php-systemd sounds grand, to my knowledge they only export the `sd_journal_send` function.
The open issues are more or less cosmetic in nature.
So as long as systemd and php do not change their API (which they most likely wont) this is most likely fine.
