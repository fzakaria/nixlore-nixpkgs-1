From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: optional formatting of Caddyfile
Date: Fri, 08 Dec 2023 22:50:39 +0000
Message-ID: <266145.c1847941613@nixpkgs.nixlore.dev>
In-Reply-To: <266145@nixpkgs.nixlore.dev>
References: <266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266145#issuecomment-1847941613
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, looks like you didn't request any caddy module maintainers here, which is probably why no one has provided feedback yet.

I am honestly not sure why we even `caddy fmt` the file to begin with.
An unformatted file that is syntactically correct does not prevent caddy from starting.

cc @Sohalt
