From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Tue, 05 Mar 2024 12:20:32 +0000
Message-ID: <290662.c1978647018@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1978647018
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this helps, but I have ACR38U-N1 smart card reader and `services.pcscd.enable = true` (no plugins) in my NixOS config and `gp -i` (GlobalPlatformPro) picks up card info. Maybe the plugins are outdated and shouldn't be used anymore?
