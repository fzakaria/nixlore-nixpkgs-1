From: "ajmasia" <ajmasia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Tue, 23 Jul 2024 05:57:57 +0000
Message-ID: <264454.c2244314413@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-2244314413
X-GitHub-Login: ajmasia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ajmasia I've opened up another PR to address your missing dir issues: [nyabinary#5](https://github.com/nyabinary/nixpkgs/pull/5)
> 
> > When the service starts, the network is offline and Portmaster cannot finish its configuration.
> 
> What do you mean with that? Does Portmaster block connections to the internet? I started normally for me and when opening the webui I got a wizard guiding me through initial setup.

Sorry, I don't think I made myself clear.

Situations:
1. If I start the portmaster service when I am connected by VPN, all outgoing connections are blocked and I have no internet access. If I disconnect the VPN, everything goes back to normal.

3. If I disconnect the VPN and start portmaster it works normally and I have access to the internet, but I cannot connect to a vpn afterwards.
