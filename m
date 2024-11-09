From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: remove duplicate use of the tempAddresses parameter
Date: Sat, 09 Nov 2024 15:54:47 +0000
Message-ID: <348517.c2466265963@nixpkgs.nixlore.dev>
In-Reply-To: <348517@nixpkgs.nixlore.dev>
References: <348517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348517#issuecomment-2466265963
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I boot the server I get this error in the logs:
```
  systemd-sysctl[3450]: Couldn't write '2' to 'net/ipv6/conf/enp3s0/use_tempaddr', ignoring: No such file or directory
```
