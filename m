From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: fix test by creating Gitolite repositories
Date: Mon, 20 Jan 2025 00:47:40 +0000
Message-ID: <373522.c2601113647@nixpkgs.nixlore.dev>
In-Reply-To: <373522@nixpkgs.nixlore.dev>
References: <373522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373522#issuecomment-2601113647
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still failing…

Hm, no more "upstream timed out", just a curl timeout AFAICS, more verbose logs for curl and journal of public-inbox-httpd would help. So next step would be to reproduce locally using qemu-system-aarch64. Not sure I'll dig that hole though.
