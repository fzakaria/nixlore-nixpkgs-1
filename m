From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Mon, 15 Jan 2024 20:29:00 +0000
Message-ID: <281102.c1892733083@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-1892733083
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this occurred when you updated past #277268? I'm guessing it might have altered some of your settings.

In the mullvad gui, under VPN settings, what do you have set for:
1. Local Network Sharing
2. Lockdown mode

You probably want Local Network Sharing -> Enabled and Lockdown mode -> Disabled.
