From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: system.etc.overlay.enable make system unable to login after reboot
Date: Mon, 26 Aug 2024 13:21:03 +0000
Message-ID: <337226.c2310203644@nixpkgs.nixlore.dev>
In-Reply-To: <337226@nixpkgs.nixlore.dev>
References: <337226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337226#issuecomment-2310203644
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur thanks for explanation. May be you denote it in docs/comments, that state not fully transferred?

Also -- would it enough to move passwd+shadow from current /etc to /.rw-etc/upper?
