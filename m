From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Thu, 08 Feb 2024 00:41:04 +0000
Message-ID: <284736.c1933177525@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1933177525
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I used the wrong library path. The workaround still works. Launching Mathematica without setting the env var still has the same error, though.
