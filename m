From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_invidious:_error_message_advises_to_set_`services.invidious?= =?utf-8?q?.database.user`_which_doesn=E2=80=99t_exist?=
Date: Wed, 03 Jan 2024 14:24:00 +0000
Message-ID: <278480.c1875453346@nixpkgs.nixlore.dev>
In-Reply-To: <278480@nixpkgs.nixlore.dev>
References: <278480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278480#issuecomment-1875453346
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I’ve tried this (steps 2+ of reproduction). I’ve mistakenly wrote `cfg.settings.db.user` in my initial issue, sorry, I’ve tried setting `services.invidious.settings.db.user`. It gets config to build, but it doesn’t start with the error described in the first post. I’ll amend the issue text now.
