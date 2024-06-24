From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard service does not have an option for a config file
Date: Mon, 24 Jun 2024 13:30:35 +0000
Message-ID: <321950.c2186590858@nixpkgs.nixlore.dev>
In-Reply-To: <321950@nixpkgs.nixlore.dev>
References: <321950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321950#issuecomment-2186590858
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can't use the wg-quick service because it doesn't support network namespacing. writing my own systemd service with the wg-quick command also didn't work because it would configure the wireguard interface (as the default gateway) before i could put it into the namespace.
