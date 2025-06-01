From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Sun, 01 Jun 2025 11:25:23 +0000
Message-ID: <412880.c2927067403@nixpkgs.nixlore.dev>
In-Reply-To: <412880@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#issuecomment-2927067403
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding testing: I don't really know how to test it. :eyes:
Running
```bash
nix build .#crowdsec-firewall-bouncer
./result/bin/crowdsec-firewall-bouncer
```
gives me this:
```
FATA[0000] configuration file is required
```
Running
```
./result/bin/crowdsec-firewall-bouncer --help
```
prints the help page.
