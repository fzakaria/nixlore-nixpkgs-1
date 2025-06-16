From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Mon, 16 Jun 2025 06:08:54 +0000
Message-ID: <281102.c2975221060@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-2975221060
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use this to see if lockdown mode is on using the cli app if you don't have the gui:
```
mullvad lockdown-mode get
```
Then you can use this to enable or disable:
```
mullvad lockdown-mode set <value>
```
