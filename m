From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tor: add option for obfs 4 port
Date: Mon, 05 May 2025 06:24:33 +0000
Message-ID: <404090.c2850021686@nixpkgs.nixlore.dev>
In-Reply-To: <404090@nixpkgs.nixlore.dev>
References: <404090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404090#issuecomment-2850021686
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, even though the module does not expose this option specifically, you can still use it:

```nix
services.tor.settings.ServerTransportListenAddr = "obfs4 0.0.0.0:443";
```
