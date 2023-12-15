From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox: 3.38 -> 3.40
Date: Fri, 15 Dec 2023 18:21:12 +0000
Message-ID: <266855.c1858308853@nixpkgs.nixlore.dev>
In-Reply-To: <266855@nixpkgs.nixlore.dev>
References: <266855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266855#issuecomment-1858308853
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, does that button works on your side ?

Yes, but it requires opening the firewall
```
networking.firewall.allowedUDPPorts = [ 5678 ];
```

I wanted to write a module for it, but got stuck on trying to come up with a rule for MACtelnet.
