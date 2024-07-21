From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Option to allow containers to bind to specific interfaces
Date: Sun, 21 Jul 2024 10:21:34 +0000
Message-ID: <328812.c2241557003@nixpkgs.nixlore.dev>
In-Reply-To: <328812@nixpkgs.nixlore.dev>
References: <328812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812#issuecomment-2241557003
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For something more complicated like this we simply use the more advanced NAT features of nixos like here: https://gitlab.com/garuda-linux/infra-nix/-/blob/main/nixos/modules/nspawn-containers.nix?ref_type=heads#L150
