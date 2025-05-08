From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager: Add wait-online option
Date: Thu, 08 May 2025 06:28:18 +0000
Message-ID: <405109.c2861923923@nixpkgs.nixlore.dev>
In-Reply-To: <405109@nixpkgs.nixlore.dev>
References: <405109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405109#issuecomment-2861923923
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a dedicated option would certainly nice, but you can do this right now with:
```nix
systemd.services.NetworkManager-wait-online.wantedBy = lib.mkForce [ ];
```
