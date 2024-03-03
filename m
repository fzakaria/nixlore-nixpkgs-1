From: "pallix" <pallix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns option does not work
Date: Sun, 03 Mar 2024 19:14:02 +0000
Message-ID: <291868.c1975268541@nixpkgs.nixlore.dev>
In-Reply-To: <291868@nixpkgs.nixlore.dev>
References: <291868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291868#issuecomment-1975268541
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking time to develop these tests. Does your test simulate the dhcp server pushing a domain for resolution?

I don't think I have `networkd` ?

```
sudo systemctl list-units | grep network
[sudo] password for user: 
  network-addresses-enp0s31f6.service                                                    loaded active exited    Address configuration of enp0s31f6
  network-addresses-wlp9s0.service                                                       loaded active exited    Address configuration of wlp9s0
  network-addresses-wwan0.service                                                        loaded active exited    Address configuration of wwan0
  network-local-commands.service                                                         loaded active exited    Extra networking commands.
  network-setup.service                                                                  loaded active exited    Networking Setup
  network-online.target                                                                  loaded active active    Network is Online
  network-pre.target                                                                     loaded active active    Preparation for Network
  network.target                                                                         loaded active active    Network
```
