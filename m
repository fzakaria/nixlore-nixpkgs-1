From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Sun, 15 Sep 2024 09:42:54 +0000
Message-ID: <341867.c2351501021@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2351501021
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. 

I had this in the config which was causing trouble.

```
boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;
```
