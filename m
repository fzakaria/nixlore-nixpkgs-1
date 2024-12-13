From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: Add default and fallback shell
Date: Fri, 13 Dec 2024 17:57:17 +0000
Message-ID: <356269.c2541972349@nixpkgs.nixlore.dev>
In-Reply-To: <356269@nixpkgs.nixlore.dev>
References: <356269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356269#issuecomment-2541972349
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to figure out if this has security implications.  Can `shell_fallback` allow someone whose shell is set to `/usr/sbin/nologin` or `/bin/false` to login when they otherwise would be denied?
