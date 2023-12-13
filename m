From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Wed, 13 Dec 2023 02:56:16 +0000
Message-ID: <273062.c1853187895@nixpkgs.nixlore.dev>
In-Reply-To: <273062@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#issuecomment-1853187895
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's in there already, no ?

~~I think it needs to be added here: https://github.com/nixos/nixpkgs/blob/987845b73e265113c1368efe4a5825fc7eed61bb/nixos/modules/system/boot/systemd.nix#L22~~ nvm, I see you added it in this PR! Just curious, how does the test work without adding the bless-boot-generator to `systemd.generators`? Isn't that what links in the `systemd-bless-boot.service` unit on startup?
