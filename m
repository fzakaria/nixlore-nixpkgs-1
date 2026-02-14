From: "0x006E" <0x006E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Sat, 14 Feb 2026 10:01:05 +0000
Message-ID: <425431.c3901612372@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3901612372
X-GitHub-Login: 0x006E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had the same error as @orbera for openvpn, when it was set wireguard, it was showing 
```
RuntimeError: Error adding KS connection: nm-settings-error-quark: Insufficient privileges (1)
```
By adding my user to the group `networkmanager` and restarting the shell, I was able to connect using the app.
