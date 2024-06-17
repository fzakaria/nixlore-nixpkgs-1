From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-04-30 -> 8.2-unstable-2024-06-13
Date: Mon, 17 Jun 2024 03:18:22 +0000
Message-ID: <316783.c2172099075@nixpkgs.nixlore.dev>
In-Reply-To: <316783@nixpkgs.nixlore.dev>
References: <316783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316783#issuecomment-2172099075
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last "released" tag is just `vNext` and the tag before that was `8.2`. I do not think if it would be appropriate to hardcode "0" as the version prefix. 

8.2 could work. And we could use `tagConverter` to convert the tag appropriately? https://github.com/NixOS/nixpkgs/blob/ca4f0becf996b69b22598649b0bc9b52ef9f7b5d/pkgs/common-updater/unstable-updater.nix#L20
