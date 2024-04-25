From: "nmxcgeo" <nmxcgeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: ACME (lego) IPv6 is mandatory
Date: Thu, 25 Apr 2024 15:20:04 +0000
Message-ID: <287606.c2077560554@nixpkgs.nixlore.dev>
In-Reply-To: <287606@nixpkgs.nixlore.dev>
References: <287606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287606#issuecomment-2077560554
X-GitHub-Login: nmxcgeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding 
> Hosting your server with a domain name is not possible if you don't have IPv6. LEGO verification is only possible using this protocol. 

and 
> On the DNS side, I tried to fill in only an "A" record, without success. A "AAAA" record is mandatory.

I think the Let's Encrypt documentation states the opposite: https://letsencrypt.org/docs/ipv6-support/
Furthermore, I have a NixOS server that has only an IPv4 address and an A record and it retrieves its certificate flawlessly.
