From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] openbb-terminal: init at 3.2.4
Date: Tue, 03 Dec 2024 21:09:16 +0000
Message-ID: <274139.c2515555572@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139#issuecomment-2515555572
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, that was some nice work
openbb released a cli
https://docs.openbb.co/cli
it looks similar to the old terminal. However it looks like there are many more dependencies since it uses data from many different sources.
https://github.com/OpenBB-finance/OpenBB/blob/develop/openbb_platform/pyproject.toml
(the cli has the openbb_platform as a main dependency).
This was just to say that openbb isn't necessarily dead.
I'm personally going to try to use this as a raw python package first to test it out, but if you ever end up wanting to package it, ping me and we can split the work.
