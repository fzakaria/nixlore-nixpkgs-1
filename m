From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Tue, 28 Oct 2025 16:11:38 +0000
Message-ID: <355450.c3457305807@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-3457305807
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > dhcpcd ignores bridge interfaces unless they are explicitly declared
> 
> there is an `allowInterfaces`
> 
> networking.dhcpcd.allowInterfaces = [ "br0" ];
> 
> but that does not help :/

Try `networking.interfaces.br0.useDHCP = true;`? (I have that in my config.)
