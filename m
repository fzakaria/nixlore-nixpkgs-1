From: "nishirken" <nishirken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn3: Could not start new VPN session: New tunnel did not respond
Date: Mon, 03 Feb 2025 11:48:37 +0000
Message-ID: <379074.c2630724701@nixpkgs.nixlore.dev>
In-Reply-To: <379074@nixpkgs.nixlore.dev>
References: <379074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379074#issuecomment-2630724701
X-GitHub-Login: nishirken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.resolved.enable = true;
```
Solved the issue. It somehow worked on 24.05 without this option.
