From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver: 0.6.3.0 -> 0.6.4.0
Date: Sat, 23 Dec 2023 21:20:51 +0000
Message-ID: <276287.c1868372053@nixpkgs.nixlore.dev>
In-Reply-To: <276287@nixpkgs.nixlore.dev>
References: <276287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276287#issuecomment-1868372053
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed some fixes, it seems in my machine for some reason the hash was different (maybe they re-released, maybe GitHub changed the hashes silently like it does sometimes).

Also add a check in the test to increase reliability, since in my system the test would fail but in CI it is working.
