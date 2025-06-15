From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Sun, 15 Jun 2025 19:01:38 +0000
Message-ID: <416733.c2974600846@nixpkgs.nixlore.dev>
In-Reply-To: <416733@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#issuecomment-2974600846
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the security?

To reiterate, this is a language-binding for a *single* function (sd_journal_send[v]) to the well maintained journald component of systemd. It's signature simply has not changed in 7 years, i.e. it is *stable*.
