From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard service does not have an option for a config file
Date: Sun, 23 Jun 2024 13:57:13 +0000
Message-ID: <321950.c2185000368@nixpkgs.nixlore.dev>
In-Reply-To: <321950@nixpkgs.nixlore.dev>
References: <321950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321950#issuecomment-2185000368
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oopsie… i picked you because you both the last people that touched the wireguard module though.

i just realized though that the DNS config option is specific to wg-quick, aswell as other config options it seems. still, VPN providers say that the config they give you is a wireguard config, not a wg-quick config.

still, the wg command supports config files
