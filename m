From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma5: Authentication is required to suspend the system
Date: Mon, 05 May 2025 09:59:14 +0000
Message-ID: <402597.c2850502039@nixpkgs.nixlore.dev>
In-Reply-To: <402597@nixpkgs.nixlore.dev>
References: <402597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402597#issuecomment-2850502039
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasgv, what happens if you set `powerManagement.enable = false;` in https://github.com/pbek/nixcfg/blob/785dec1b37376309daf92eaee4cf76ba3e081410/hosts/dp05/configuration.nix#L60C5-L60C34, build and switch to the config and reboot?
