From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 27 May 2025 11:47:01 +0000
Message-ID: <388463.c2912214306@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2912214306
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dabbled with rendering the configuration from native nix types. I think this could simplify interactions with the module quite a bit. And now that you're introducing breaking changes this might be a good time to make the jump.

https://gist.github.com/mweinelt/b4c6821a9d3a9cfa3edffa13d4c7b559
