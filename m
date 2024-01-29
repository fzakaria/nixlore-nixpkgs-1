From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Mon, 29 Jan 2024 19:47:52 +0000
Message-ID: <284736.c1915442879@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1915442879
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using nix-shell -p dbus.lib does not work, either

Yeah, by personal experience that is expected.

> Still does not make any difference

Now, if building my branch does not work either... I'm really not sure what the issue is, sadly.

Have you tried to check if your dbus service is working properly?
