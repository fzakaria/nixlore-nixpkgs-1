From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.21 -> 9.18.24
Date: Sat, 17 Feb 2024 14:20:18 +0000
Message-ID: <288662.c1950221964@nixpkgs.nixlore.dev>
In-Reply-To: <288662@nixpkgs.nixlore.dev>
References: <288662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288662#issuecomment-1950221964
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I commented inxi in my config, so it is not a problem for me
```
spiage@nixos:~$ nix-store --query --referrers /nix/store/xsh7kvimik2ssp050c2j0c5jvgls3pir-bind-9.18.21
/nix/store/xsh7kvimik2ssp050c2j0c5jvgls3pir-bind-9.18.21
/nix/store/n96l5hfz7ysy75p6ngl7pqi9bwdmjp5c-bind-9.18.21-dnsutils
spiage@nixos:~$ nix-store --query --referrers /nix/store/n96l5hfz7ysy75p6ngl7pqi9bwdmjp5c-bind-9.18.21-dnsutils
/nix/store/1i4pn3b0bl7rmvb0qwzvy6g0zd9qpnfj-inxi-3.3.04-1

```
