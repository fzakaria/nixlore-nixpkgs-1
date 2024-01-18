From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.rasterio: 1.3.9 -> 4"
Date: Thu, 18 Jan 2024 11:04:16 +0000
Message-ID: <281747.c1898264845@nixpkgs.nixlore.dev>
In-Reply-To: <281747@nixpkgs.nixlore.dev>
References: <281747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281747#issuecomment-1898264845
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I confirm running
> 
> ```
> $ ./maintainers/scripts/update-python-libraries pkgs/development/python-modules/rasterio/default.nix
> 
> INFO:root:Updating packages...
> INFO:root:Path /home/imincik/Projects/nix/nixpkgs/code/pkgs/development/python-modules/rasterio/default.nix: updated rasterio from 1.3.9 to 4
> INFO:root:Finished updating packages.
> INFO:root:1 package(s) updated
> ```
> 
> caused the change.
> 
> I don't want to add `passthru.skipBulkUpdate = true` to all packages which I maintain. I would be happier if such bulk changes would be properly reviewed by package maintainers. I haven't seen any review notification for this.

thats very good point, maybe we can fix updater to prevent upgrades to tag that has earlier created date ?
