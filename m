From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: return to merged runtime directory; preserve runtime directories
Date: Fri, 15 Dec 2023 13:53:23 +0000
Message-ID: <274460.c1857918454@nixpkgs.nixlore.dev>
In-Reply-To: <274460@nixpkgs.nixlore.dev>
References: <274460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274460#issuecomment-1857918454
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kea # [    6.158301] kea-dhcp4[928]: 2023-12-15 13:43:46.991 INFO  [kea-dhcp4.commands/928.139836109307968] COMMAND_ACCEPTOR_START Starting to accept connections via unix domain socket bound to /run/kea/dhcp4.sock

> kea # [    8.327937] kea-exporter[980]: Socket at /run/kea/dhcp4.sock does not exist. Is Kea running?

I think they're using the same path though?
