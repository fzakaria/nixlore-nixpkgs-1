From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs-assistant failed to use in nix-shell
Date: Thu, 13 Jun 2024 16:54:06 +0000
Message-ID: <319577.c2166245691@nixpkgs.nixlore.dev>
In-Reply-To: <319577@nixpkgs.nixlore.dev>
References: <319577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319577#issuecomment-2166245691
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the nix-shell -p error but the application doesn't run properly. Looking into if we need to do some env variable nonsense because of the way the application works.
