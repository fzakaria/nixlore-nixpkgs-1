From: "forest-cat" <forest-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules/firefly-iii: dormant cache prevents updating
Date: Wed, 20 Nov 2024 19:22:53 +0000
Message-ID: <346864.c2489374346@nixpkgs.nixlore.dev>
In-Reply-To: <346864@nixpkgs.nixlore.dev>
References: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864#issuecomment-2489374346
X-GitHub-Login: forest-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @timhae This has been reported before and, for right now, I'd just recommend clearing the cache as mentioned in this [bug report](https://github.com/NixOS/nixpkgs/issues/344821), which you've already done. I will change the maintenance script to do it manually the next time I push a `firefly-iii` update. :)
> 
> Let's keep this bug open till then just to track this issue.
> 
> For anyone else who stumbles across this issue, just run `rm /var/lib/firefly-iii/cache/config.php` and it should work.

didn't work for me :c
