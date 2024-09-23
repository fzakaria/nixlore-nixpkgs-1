From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QTPass segfaults
Date: Mon, 23 Sep 2024 23:50:23 +0000
Message-ID: <336760.c2369795264@nixpkgs.nixlore.dev>
In-Reply-To: <336760@nixpkgs.nixlore.dev>
References: <336760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336760#issuecomment-2369795264
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try whether it runs with `QT_QPA_PLATFORM=xcb`?

If so, something like https://github.com/NixOS/nixpkgs/blob/81c2eef9bcdf047cc699e75fb0012d4bb3f35446/pkgs/applications/networking/instant-messengers/teamspeak/client.nix#L100-L101 could be used to work around this issue on the Nixpkgs side.
