From: "poseidon-rises" <poseidon-rises@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager: Add wait-online option
Date: Sun, 11 May 2025 03:01:22 +0000
Message-ID: <405109.c2869370155@nixpkgs.nixlore.dev>
In-Reply-To: <405109@nixpkgs.nixlore.dev>
References: <405109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405109#issuecomment-2869370155
X-GitHub-Login: poseidon-rises
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a dedicated option would certainly nice, but you can do this right now with:
> 
> systemd.services.NetworkManager-wait-online.wantedBy = lib.mkForce [ ];

I'm currently using:

```nix
systemd.services.NetworkManager-wait-online.enable = false;
```
Which does the trick for now, but I think this deserves its own option given that networkd has an option for it.
