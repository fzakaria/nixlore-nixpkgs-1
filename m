From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Tue, 11 Mar 2025 11:43:37 +0000
Message-ID: <379111.c2713838469@nixpkgs.nixlore.dev>
In-Reply-To: <379111@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#issuecomment-2713838469
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a new commit with the following changes:

* split dev & man outputs
* strict deps
* ncurses for ftptop
* perl for the ftpasswd shebang (also, built against libxcrypt-legacy since ftpasswd only supports sha256-crypt)
* we decided to remove the module for now: the trivial systemd service is easy enough to write on your own and we'll probably want something more sophisticated here eventually.
