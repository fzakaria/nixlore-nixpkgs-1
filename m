From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Tue, 28 Oct 2025 15:47:37 +0000
Message-ID: <355450.c3457181620@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-3457181620
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dhcpcd ignores bridge interfaces unless they are explicitly declared

there is an `allowInterfaces`

```nix
networking.dhcpcd.allowInterfaces = [ "br0" ];
```

but that does not help :/
