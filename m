From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Wed, 24 Apr 2024 16:07:11 +0000
Message-ID: <281102.c2075309289@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-2075309289
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing this occurred when you updated past #277268? I'm guessing it might have altered some of your settings.
> 
> In the mullvad gui, under VPN settings, what do you have set for:
> 
>     1. Local Network Sharing
> 
>     2. Lockdown mode
> 
> 
> You probably want Local Network Sharing -> Enabled and Lockdown mode -> Disabled.

I've never had the mullvad gui installed but this issue seems to have happened anyway. I'm updating to newest unstable now and will see if that fixes things. Otherwise I'll try:

- checking lockdown mode and local network sharing are disabled with the cli (if possible)
- install the gui and disable lockdown mode/local network sharing

Perhaps a default changed with lockdown mode or local network sharing and that's what broke things for me recently.
