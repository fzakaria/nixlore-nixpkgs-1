From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq : warning: interface enp193s0f3u1 does not currently exist but the interface is shown in ip a output
Date: Mon, 09 Sep 2024 22:12:05 +0000
Message-ID: <340870.c2339244330@nixpkgs.nixlore.dev>
In-Reply-To: <340870@nixpkgs.nixlore.dev>
References: <340870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340870#issuecomment-2339244330
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `wlp1s0`, the WIFI's interface is found and properly bound and now it is working...

Maybe there is some kind of race condition between some network service and the dnsmasq service

> DHCP, sockets bound exclusively to interface enp193s0f3u1

Something isn't really clear because it fails sometimes and works sometimes
