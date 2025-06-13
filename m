From: "Star-veil" <Star-veil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 13 Jun 2025 13:04:40 +0000
Message-ID: <379731.c2970329249@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2970329249
X-GitHub-Login: Star-veil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to throw my 2 cents in, @nezia1's changes work great for me, immediately fixed all and any keyring issues ever for months by now. SSH works, if auto unlock isnt on it'll simply ask you once to input the password and it'll stay open till you logout. As much as this is worth, everything seems to be working as expected under Hyprland.
