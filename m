From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at 0.1.4
Date: Sun, 15 Dec 2024 21:34:56 +0000
Message-ID: <358856.c2544083103@nixpkgs.nixlore.dev>
In-Reply-To: <358856@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856#issuecomment-2544083103
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go implementation of `libolm` is considered
> an experimental feature

Currently, all of mautrix stack (mautrix-docker, mautrix-slack, mautrix-meta, mautrix-googlechat, mautrix-telegram) uses `libolm` and have this issue. Migrating users "by default" to an "experimental crypto lib" is not the kind of thing I'd like to do.
