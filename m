From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: VLAN interfaces are not brought up if systemd-resolved is enabled
Date: Sun, 20 Oct 2024 19:37:47 +0000
Message-ID: <349882.c2425190523@nixpkgs.nixlore.dev>
In-Reply-To: <349882@nixpkgs.nixlore.dev>
References: <349882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349882#issuecomment-2425190523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conditions where based on the content of scripts at the time. If enabling resolvconf alone shouldn't create the unit, feel free to pr it. I don't have anything to test it against, i just dropped the unit from my system which I shouldn't have had based on my config.
