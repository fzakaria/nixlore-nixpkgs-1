From: "Xiloe" <Xiloe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.2.8 -> 1.2.9
Date: Thu, 17 Apr 2025 08:40:17 +0000
Message-ID: <397584.c2812194822@nixpkgs.nixlore.dev>
In-Reply-To: <397584@nixpkgs.nixlore.dev>
References: <397584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397584#issuecomment-2812194822
X-GitHub-Login: Xiloe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.2.8 has a bug with websocket connections so 1.2.9 is very much needed

1.2.9 still have issues with nextjs, seems like it got fixed in 1.2.10 today though, I made a PR.

Also you can use a PR commit hash in your nix config or if you use nixpacks, works as expected.
